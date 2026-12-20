
<!-- README.md is generated from README.Rmd. Please edit that file -->

# warcexamples

<!-- badges: start -->

[![REPREX](https://img.shields.io/badge/technology-reprex-4EC0E4.svg)](https://reprex.nl/)
[![dataobservatory](https://img.shields.io/badge/ecosystem-dataobservatory.eu-3EA135.svg)](https://github.com/dataobservatory-eu/)
<!-- badges: end -->

The goal of `warcexamples` is to provide documented, reproducible
experimental materials for the development, testing and demonstration of
tools for web archiving, digital preservation, documentary description
and semantic interoperability.

The package is organised around a progressively evolving digital
collection with a known documentary history. Successive published states
of the collection are independently captured in Web ARChive (WARC) and
Web Archive Collection Zipped (WACZ) formats.

## Experimental collection

The experimental collection builds on photographic records documenting
cultural heritage objects and archival materials associated with Dēliņi,
previously used in the development of Betwixt.

The collection progressively introduces documentary resources, digital
instantiations, human-readable descriptions and machine-readable
semantic representations.

The experimental website is maintained separately from the package
documentation and is intended to be published at
<https://dataobservatory-eu.github.io/warcexamples/>.

## Methodological foundations

The experimental design draws on the Open Archival Information System
(OAIS) reference model, Records in Contexts – Foundations of Archival
Description (RiC-FAD), and the Records in Contexts Ontology (RiC-O).

The accompanying vignettes document the conceptual foundations,
documentary history, publication activities, archival captures and
intended reuse of the experimental materials.

## Related packages

The experimental materials are intended to support the development and
demonstration of interoperable workflows across `warc`, `fscontext`,
`gitless`, `dataset`, `ntriples`, `wikibaser` and Betwixt.

## Installation

You can install the development version of `warcexamples` from
[GitHub](https://github.com/dataobservatory-eu/warcexamples) with:

``` r
# install.packages("pak")
pak::pak("dataobservatory-eu/warcexamples")
```

## Development status

The package and its experimental collection are under initial
development. Archived fixtures, accessor functions and practical
examples will be introduced progressively.

## Archival preservation and distribution

Successive published states of each experimental collection are
independently captured using Webrecorder tools and preserved in Web
ARChive (WARC) and Web Archive Collection Zipped (WACZ) formats.

Each documented collection release, beginning with version 0.1.0,
constitutes a distinct experimental publication state. Its archival
representations and accompanying provenance and fixity information are
deposited in Zenodo as a versioned research deposit.

Each deposited version receives a version-specific Digital Object
Identifier (DOI), while a concept DOI identifies the evolving series of
archival deposits associated with the experimental collection.

The version-specific DOI provides a persistent reference to a particular
set of experimental materials, supporting reproducible research,
software testing and methodological demonstrations independently of
subsequent changes to the live website.

The `warcexamples` package is intended to facilitate the discovery,
retrieval and reuse of these externally preserved archival fixtures
without requiring all experimental materials to be distributed with the
R package itself.

## Release strategy

The package follows a fixture-driven development and release strategy.
During initial development, package releases are coordinated with
successive documented publication states of the experimental collection.

Each release introduces new archival fixtures, associated functionality,
documentation and tests. Previously released fixtures remain
persistently accessible through Zenodo and provide reference materials
for regression testing and reproducible research.

The initial release (0.1.0) establishes the documentary and technical
baseline of a digital collection before the publication of its first
collection item. Subsequent releases progressively introduce documentary
resources, media formats, digital instantiations and semantic
representations of increasing complexity.
