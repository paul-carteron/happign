test_that("x_to_iso works", {

   expect_error(x_to_iso(happign:::line), "LINESTRING")
   expect_error(x_to_iso(happign:::multiline), "MULTILINESTRING")
   expect_error(x_to_iso(happign:::multipoint), "MULTIPOINT")
   expect_error(x_to_iso(happign:::poly), "POLYGON")
   expect_error(x_to_iso(happign:::multipoly), "MULTIPOLYGON")

   expect_error(x_to_iso(NULL), "NULL")
   expect_error(x_to_iso(NA), "logical")
   expect_error(x_to_iso(NaN), "numeric")

   one_point <- x_to_iso(happign:::point)
   expect_equal(class(one_point), "list")
   expect_length(one_point, 1)
   expect_equal(one_point, list("-4.344,47.813"))

   multiple_point <- x_to_iso(c(happign:::point, happign:::point))
   expect_equal(class(multiple_point), "list")
   expect_length(multiple_point, 2)
   expect_equal(multiple_point, list("-4.344,47.813", "-4.344,47.813"))

})

test_that("build_iso_query works", {

   req <- build_iso_query(
      point = "point",
      source = "source",
      value = "value",
      type = "type",
      profile = "profile",
      direction = "direction",
      constraints = "constraints",
      distance_unit = "distance_unit",
      time_unit = "time_unit"
   )

   expect_match(req$url,
                "https://data.geopf.fr/navigation/isochrone")
   expect_equal(req$options$ssl_verifypeer, 0)

   req_list <- build_iso_query(
      point = x_to_iso(happign:::point),
      source = "pgr",
      value = 5,
      type = "time",
      profile = "car",
      direction = "departure",
      constraints = NULL,
      distance_unit = NULL,
      time_unit = "minute"
   )

   expect_match(req_list$url, "point=-4\\.344%2C47\\.813")
})

test_that("get_iso parses IGN wrapper response and standard GeoJSON", {

   ign_wrapper_body <- paste0(
      '{"point":"-4.344,47.813","resource":"bdtopo-valhalla",',
      '"resourceVersion":"2026-12-25","costType":"time","costValue":5,',
      '"timeUnit":"minute","profile":"car","direction":"departure",',
      '"crs":"EPSG:4326","geometry":{"coordinates":[[[-4.326999,47.840024],',
      '[-4.344,47.813],[-4.320,47.813],[-4.326999,47.840024]]],',
      '"type":"Polygon"},"constraints":[]}'
   )

   httr2::with_mocked_responses(
      \(req) httr2::response(
         status_code = 200,
         headers = list("Content-Type" = "application/json"),
         body = charToRaw(ign_wrapper_body)
      ),
      {
         iso <- get_isochrone(happign:::point, 5)
         expect_s3_class(iso, "sf")
         expect_true(all(st_is(iso, "POLYGON")))
         expect_true(all(st_is_valid(iso)))
         expect_named(iso, "geometry")
         expect_equal(nrow(iso), 1L)
         expect_equal(sf::st_crs(iso)$epsg, 4326L)
         coords <- sf::st_coordinates(iso)
         expect_equal(unname(coords[1, "X"]), -4.326999, tolerance = 1e-6)
         expect_equal(unname(coords[1, "Y"]), 47.840024, tolerance = 1e-6)

         isos <- get_iso(c(happign:::point, happign:::point), 5)
         expect_s3_class(isos, "sf")
         expect_true(all(st_is(isos, "POLYGON")))
         expect_named(isos, "geometry")
         expect_equal(nrow(isos), 2L)

         dist <- get_isodistance(happign:::point, 500)
         expect_s3_class(dist, "sf")
         expect_true(all(st_is(dist, "POLYGON")))
         expect_named(dist, "geometry")
      }
   )

   geojson_feature_body <- paste0(
      '{"type":"Feature","properties":{},',
      '"geometry":{"type":"Polygon","coordinates":[[[-4.344,47.813],',
      '[-4.340,47.813],[-4.340,47.817],[-4.344,47.817],[-4.344,47.813]]]}}'
   )

   httr2::with_mocked_responses(
      \(req) httr2::response(
         status_code = 200,
         headers = list("Content-Type" = "application/json"),
         body = charToRaw(geojson_feature_body)
      ),
      {
         iso_geojson <- get_isochrone(happign:::point, 5)
         expect_s3_class(iso_geojson, "sf")
         expect_true(all(st_is(iso_geojson, "POLYGON")))
         expect_named(iso_geojson, "geometry")
      }
   )
})

# test_that("get_iso_works", {
#       skip_on_cran()
#       skip_on_ci()
#       skip_if_offline()
#
#       time_minute <- get_iso(happign:::point, 5, "time")
#       expect_s3_class(time_minute, "sf")
#       expect_true(st_is(time_minute, "POLYGON"))
#       expect_named(time_minute, "geometry")
#
#       time_second <- get_iso(happign:::point, 500, "time",
#                              time_unit = "second")
#       expect_false(time_minute == time_second)
#
#       dist <- get_iso(happign:::point, 500, "distance")
#       expect_s3_class(dist, "sf")
#       expect_true(st_is(dist, "POLYGON"))
#       expect_named(dist, "geometry")
#
#       expect_false(time_minute == dist)
#
#    })
#
# test_that("get_isodistance_works", {
#       skip_on_cran()
#       skip_on_ci()
#       skip_if_offline()
#
#       dist <- get_isodistance(happign:::point, 500)
#       expect_s3_class(dist, "sf")
#       expect_true(st_is(dist, "POLYGON"))
#       expect_named(dist, "geometry")
#
#
#    })
#
# test_that("get_isochrone_works", {
#       skip_on_cran()
#       skip_on_ci()
#       skip_if_offline()
#
#       time <- get_isochrone(happign:::point, 2)
#       expect_s3_class(time, "sf")
#       expect_true(st_is(time, "POLYGON"))
#       expect_named(time, "geometry")
#
#    })
