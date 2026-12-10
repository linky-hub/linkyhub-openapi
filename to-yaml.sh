#!/bin/sh
# Writes openapi.yaml from openapi.json.
set -eu
cd "$(dirname "$0")"
T=$(mktemp -d)
npm i --silent --no-save --prefix "$T" js-yaml@4 >/dev/null
NODE_PATH="$T/node_modules" node -e 'const y=require("js-yaml"),fs=require("fs");fs.writeFileSync("openapi.yaml",y.dump(JSON.parse(fs.readFileSync("openapi.json","utf8")),{lineWidth:-1,noRefs:true}))'
rm -rf "$T"
