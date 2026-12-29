# are_queryable

Check if a wms layer is queryable with GetFeatureInfo.

## Usage

``` r
are_queryable(apikey)
```

## Arguments

- apikey:

  API key from
  [`get_apikeys()`](https://paul-carteron.github.io/happign/reference/get_apikeys.md)
  or directly from the [IGN
  website](https://cartes.gouv.fr/aide/fr/guides-utilisateur/utiliser-les-services-de-la-geoplateforme/)

## Value

`character` containing the name of the queryable layers

## See also

[`get_location_info()`](https://paul-carteron.github.io/happign/reference/get_location_info.md)
