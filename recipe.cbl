#####################################################
# COBLE:Reproducible environment, (c) ICR 2026
# coble build --recipe recipe.cbl --validate validate/validate.sh
#####################################################
coble:
  - environment: my-env

channels:
  - bioconda
  - conda-forge

languages:
  - r-base=4.4.2
  - python=3.12

flags:
  - cran-repo: https://packagemanager.posit.co/cran/2025-04-10
  # Use one thread for maths libraries, so that results are easier to repeat.
  # Raise these numbers, or delete the lines, if your analysis is too slow.
  - export: OMP_NUM_THREADS=1
  - export: OPENBLAS_NUM_THREADS=1
  - export: MKL_NUM_THREADS=1

r-package:
  - praise

pip:
  - humanize==4.17.0
