root <- here::here("data-raw", "delini-v010")

gitless::init(
  root = root,
  record_set_id = "delini-v010",
  record_set_label = "Dēliņi v0.1.0 archival exports",
  record_set_description = paste(
    "Original WARC 1.0, WARC 1.1 and WACZ exports",
    "from the Webrecorder capture of 20 December 2026."
  ), 
  storage_id = "nvme-ssd-1tb-6a2d7763", 
  storage_description = "Internal SDD drive of author",
  environment_id = "L480", 
  environment_label = "L480-local", 
  environment_description = "Author's local environment", 
  curator_id = "0000-0001-7513-6760"
)

files <- list.files(
  path = root,
  pattern = "\\.(warc|warc\\.gz|wacz)$",
  full.names = TRUE
)

gitless::append_resource_iscc(
  root = here::here("data-raw", "delini-v010"),
  mode = "full"
)

iscc <- gitless::observe_iscc(
  files = files,
  mode = "full"
)

iscc

data_raw <- here::here("data-raw")
root <- file.path(data_raw, "delini-v010")

dir(root, all.files = TRUE)

dir(
  file.path(root, ".gitless"),
  recursive = TRUE,
  all.files = TRUE
)
library(DBI)
library(RSQLite)
library(ntriples)

library(rdflib)
library(ntriples)

root <- here::here("data-raw", "delini-v010")

provenance_file <- file.path(
  root, ".gitless", "prov", "delini-v010.nt"
)

rdf <- rdflib::rdf_parse(
  doc = provenance_file,
  format = "ntriples"
)

rdflib::rdf_serialize(
  rdf,
  doc = file.path(
    root, ".gitless", "prov", "delini-v010.ttl"
  ),
  format = "turtle",
  namespace = c(
    rico = "https://www.ica.org/standards/RiC/ontology#",
    prov = "http://www.w3.org/ns/prov#",
    dct = "http://purl.org/dc/terms/",
    rdfs = "http://www.w3.org/2000/01/rdf-schema#",
    xsd = "http://www.w3.org/2001/XMLSchema#",
    gitless = "urn:gitless:predicate:"
  )
)

rdf

root <- here::here("data-raw")

dir(root)
con <- dbConnect(
  SQLite(),
  file.path(root, ".gitless", "delini-v010_register.sqlite"),
  flags = RSQLite::SQLITE_RO
)

archives <- dbGetQuery(con, "
  SELECT
    e.file_entry_id,
    i.*
  FROM file_iscc AS i
  JOIN scan AS s
    ON i.scan_id = s.scan_id
  JOIN file_entry AS e
    ON e.root_id = s.root_id
    AND e.rel_path = i.rel_path
  WHERE i.status = 'completed'
    AND i.mode = 'full'
    AND i.scan_id = (
      SELECT scan_id FROM scan
      ORDER BY started_at DESC, rowid DESC
      LIMIT 1
    )
")

dbDisconnect(con)

archives


record_set <- DBI::dbReadTable(con, "record_set")
record_set_iri <- ntriples::iri(
  paste0(
    "urn:gitless:record-set:",
    record_set$record_set_id
  )
)
record_set