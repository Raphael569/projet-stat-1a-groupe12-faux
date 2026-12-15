library(aws.s3)

bucket_name <- "donnees-insee"
file_path <- "diffusion/GEOGRAPHIE/2019/COG_COMMUNE.csv"

communes <- aws.s3::s3read_using(
  FUN = readr::read_delim,
  delim = ";",
  object = file_path,
  bucket = bucket_name,
  locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)
