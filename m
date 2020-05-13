From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.mermaid-cli: init 8.4.8
Date: Wed, 13 May 2020 22:14:16 +0000
Message-ID: <87766.c628273490@nixpkgs.nixlore.dev>
In-Reply-To: <87766@nixpkgs.nixlore.dev>
References: <87766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87766#issuecomment-628273490
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress! Here's what's up now.
```
**INFO** Skipping Chromium download. "PUPPETEER_SKIP_CHROMIUM_DOWNLOAD" environment variable was found.
chalk@3.0.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/chalk
ansi-styles@4.2.1 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/ansi-styles
@types/color-name@1.1.1 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/@types/color-name
color-convert@2.0.1 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/color-convert
color-name@1.1.4 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/color-name
supports-color@7.1.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/supports-color
has-flag@4.0.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/has-flag
commander@4.1.1 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/commander
puppeteer@2.1.1 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/puppeteer
@types/mime-types@2.1.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/@types/mime-types
debug@4.1.1 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/debug
ms@2.1.2 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/ms
extract-zip@1.7.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/extract-zip
concat-stream@1.6.2 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/concat-stream
buffer-from@1.1.1 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/buffer-from
inherits@2.0.4 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/inherits
readable-stream@2.3.7 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/readable-stream
core-util-is@1.0.2 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/core-util-is
isarray@1.0.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/isarray
process-nextick-args@2.0.1 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/process-nextick-args
safe-buffer@5.1.2 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/safe-buffer
string_decoder@1.1.1 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/string_decoder
util-deprecate@1.0.2 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/util-deprecate
typedarray@0.0.6 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/typedarray
debug@2.6.9 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/extract-zip/node_modules/debug
ms@2.0.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/extract-zip/node_modules/ms
mkdirp@0.5.5 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/mkdirp
minimist@1.2.5 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/minimist
yauzl@2.10.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/yauzl
fd-slicer@1.1.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/fd-slicer
pend@1.2.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/pend
buffer-crc32@0.2.13 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/buffer-crc32
https-proxy-agent@4.0.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/https-proxy-agent
agent-base@5.1.1 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/agent-base
mime@2.4.5 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/mime
mime-types@2.1.27 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/mime-types
mime-db@1.44.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/mime-db
progress@2.0.3 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/progress
proxy-from-env@1.1.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/proxy-from-env
rimraf@2.7.1 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/rimraf
glob@7.1.6 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/glob
fs.realpath@1.0.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/fs.realpath
inflight@1.0.6 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/inflight
once@1.4.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/once
wrappy@1.0.2 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/wrappy
minimatch@3.0.4 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/minimatch
brace-expansion@1.1.11 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/brace-expansion
balanced-match@1.0.0 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/balanced-match
concat-map@0.0.1 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/concat-map
path-is-absolute@1.0.1 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/path-is-absolute
ws@6.2.1 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/ws
async-limiter@1.0.1 /nix/store/s6pn2q7qhndsr0bbcf861a4d03h9slyd-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/async-limiter
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: @fortawesome/fontawesome-free-webfonts@^1.0.9 (node_modules/@fortawesome/fontawesome-free-webfonts):
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/@fortawesome%2ffontawesome-free-webfonts failed: cache mode is 'only-if-cached' but no cached response available.
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: babel-cli@^6.26.0 (node_modules/babel-cli):
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/babel-cli failed: cache mode is 'only-if-cached' but no cached response available.
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: babel-preset-env@^1.7.0 (node_modules/babel-preset-env):
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/babel-preset-env failed: cache mode is 'only-if-cached' but no cached response available.
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: mermaid@^8.4.8 (node_modules/mermaid):
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/mermaid failed: cache mode is 'only-if-cached' but no cached response available.
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: standard@^11.0.1 (node_modules/standard):
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/standard failed: cache mode is 'only-if-cached' but no cached response available.
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: yarn-upgrade-all@^0.3.0 (node_modules/yarn-upgrade-all):
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/yarn-upgrade-all failed: cache mode is 'only-if-cached' but no cached response available.

up to date in 0.318s

2 packages are looking for funding
  run `npm fund` for details

/nix/store/ba8fhbmvfyh439606lni91y420yflmlc-stdenv-linux/setup: line 81: wrapProgram: command not found
builder for '/nix/store/qmip4m6yrxz55spml78dh00f7h2827kc-node__at_mermaid-js_slash_mermaid-cli-8.4.8.drv' failed with exit code 127
cannot build derivation '/nix/store/1pvaxrw1i6105d7szid5rs0qxzkswdg9-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0v9h3k9j4v8d1fi83sgm9p0g50kq3xlx-nixos-system-mus-20.03.1822.5adf2a6c116.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0v9h3k9j4v8d1fi83sgm9p0g50kq3xlx-nixos-system-mus-20.03.1822.5adf2a6c116.drv' failed
```
