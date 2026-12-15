# XActions lightweight MCP

Docker deployment of upstream [XActions](https://github.com/nirholas/XActions)
at commit `2e4258b4143448d0dd8fcad705f0ac304141a194`. The source archive
contains the exact npm pack payload from that revision, its lockfile, and
the upstream vendor files used by the lockfile. Upstream licensing and
third-party notices are included.

## Render

Use a Docker Web Service on the Free plan with a generated
`XACTIONS_MCP_TOKEN`. The container reads Render's `PORT` and exposes
`GET /health` and Streamable HTTP at `/mcp`. MCP clients send the token
as `Authorization: Bearer <token>`. X credentials belong in Render
environment variables.

The default tool allowlist exposes profile and timeline reads, article
reads, platform metadata and the official X API read interface. Upstream
also advertises draft-management tools. The image omits browser packages
and uses ephemeral local state.

The upstream `x_search_tweets` requires Chromium for X and is excluded
from this deployment. The included `x_api_get` tool accepts
`operation: searchPostsRecent` for browser-free search via the official
X API. That route needs developer credentials such as `X_BEARER_TOKEN`,
and X bills API reads by usage. Advanced geographical search results
depend on which posts carry location metadata.
