#!/usr/bin/env bash
pandoc --from=markdown -V article --citeproc --bibliography=nexus.bib -o ProjectNexus.pdf main.md
