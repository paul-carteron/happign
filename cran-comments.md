## R CMD check results

I sucessfully pass R-CMD-Check test from rhub::rhub_check().
   
Result can be found [here](https://github.com/paul-carteron/happign/actions/runs/52561653467)

`macos` failed because of other package installation

## R CMD check results

I sucessfully pass R-CMD-Check test for 5 OS :
    - {os: macos-latest,   r: 'release'}
    - {os: windows-latest, r: 'release'}
    - {os: ubuntu-latest,   r: 'devel', http-user-agent: 'release'}
    - {os: ubuntu-latest,   r: 'release'}
    - {os: ubuntu-latest,   r: 'oldrel-1'}
   
Result can be found [here](https://github.com/paul-carteron/happign/actions/runs/52570080891)

## devtools::check_win_devel() results
Status: OK

Result can be found [here](https://win-builder.r-project.org/gmi1o5QbvlyY/00check.log)

## local devtools::check() results
── R CMD check results ──────────────── happign 0.3.9 ────
Duration: 1m 54.9s

0 errors ✔ | 0 warnings ✔ | 0 notes ✔
