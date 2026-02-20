#!/bin/bash

# ******************************************************************************
# FUNCTION getDatabase
# ******************************************************************************

function getDatabase
{
  local SURL="https://www02.smt.ufrj.br/~tvdigital"
  local SDIR="database/mosquito/data/002/tgz"

  local DEST="database"


  mkdir -p $DEST

  wget -r -np -nd -c -t 0 "$SURL/$SDIR" -P $DEST -A 'flight-*.tgz'
} # End of getDatabase.


# ******************************************************************************
# FUNCTION main
# ******************************************************************************

function main
{
  getDatabase
} # End of main.


# ******************************************************************************
# CALL main
# ******************************************************************************

main

