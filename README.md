# Linky Hub OpenAPI

The OpenAPI 3.1 document for the [Linky Hub API v3](https://linkyhub.net/docs), the source every Linky Hub SDK and the [Postman collection](https://github.com/linky-hub/linkyhub-postman) is generated from.

| File | |
| --- | --- |
| [`openapi.json`](openapi.json) | The spec, as served at <https://linkyhub.net/api/v3/openapi.json> |
| [`openapi.yaml`](openapi.yaml) | The same document in YAML (`./to-yaml.sh` writes it) |

Stable raw URL for tools:

```
https://raw.githubusercontent.com/linky-hub/linkyhub-openapi/main/openapi.json
```

## How it stays current

The production server builds the spec from its own route definitions, so the live document is the source of truth. The [`sync`](.github/workflows/sync.yml) workflow fetches it every day and opens a pull request when it changes. Merging that PR is the signal for SDKs to regenerate. [`lint`](.github/workflows/lint.yml) runs [Spectral](https://github.com/stoplightio/spectral) (`spectral:oas`, failing on errors) on every push and PR, and checks the YAML matches the JSON.

## Versioning

- The API's major version is in the path: `/api/v3`. A breaking change would ship as `/api/v4` alongside v3, never inside v3.
- Within v3, changes are additive (new endpoints, fields, scopes, events). `info.version` in the spec tracks the document.
- Deprecated fields stay until the next major version and are marked `deprecated: true` (for example the per-resource list keys that repeat `data`).
- This repo's git history is the changelog: each sync PR shows exactly what changed.

## Regenerating an SDK

Each SDK repo has a generate script that reads the raw URL above, for example:

```sh
curl -fsSL https://raw.githubusercontent.com/linky-hub/linkyhub-openapi/main/openapi.json -o openapi.json
# then the SDK's own codegen step (see its README)
```

SDKs: [JavaScript](https://github.com/linky-hub/linkyhub-js) · [Python](https://github.com/linky-hub/linkyhub-python) · [Go](https://github.com/linky-hub/linkyhub-go) · [PHP](https://github.com/linky-hub/linkyhub-php) · [Ruby](https://github.com/linky-hub/linkyhub-ruby) · [Java](https://github.com/linky-hub/linkyhub-java) · [Kotlin](https://github.com/linky-hub/linkyhub-kotlin) · [.NET](https://github.com/linky-hub/linkyhub-dotnet) · [Rust](https://github.com/linky-hub/linkyhub-rust) · [Swift](https://github.com/linky-hub/linkyhub-swift)

## Auth in the spec

Two security schemes: `atlas` (OAuth 2.1 authorization code with PKCE, via `https://linkyhub.net/atlas`) and `personalKey` (a bearer personal API key, `ak_...`). See [Scopes](https://linkyhub.net/docs/scopes).

## License

MIT
