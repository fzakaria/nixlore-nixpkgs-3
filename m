From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [26.11] pnpm_11_latest: init at 11.29.1
Date: Thu, 31 Dec 2026 10:51:12 +0000
Message-ID: <606962.c8251881770@nixpkgs.nixlore.dev>
In-Reply-To: <606962@nixpkgs.nixlore.dev>
References: <606962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606962#issuecomment-8251881770
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606962`
Commit: `c094372008cac2048b17ee10ee2208a755baaa61`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- tests.writers.bin.js
- tests.writers.simple.js

  ❌ 4 packages failed to build:

- deadlock-mod-manager-cef
- n8n
- gitify
- vue-language-server

  ✅ 145 packages built:

- agent-browser
- elk
- emmet-language-server
- equicord
- ansible-language-server
- astro-language-server
- autobrr
- feishin-web
- firecrawl-cli
- firecrawl-mcp
- fmd-server
- bichon
- excalidraw-cli
- codex-security
- deepseek-harness
- ghost-cli
- backrest
- akkoma-fe
- gitea
- home-assistant-custom-lovelace-modules.atomic-calendar-revive
- home-assistant-custom-lovelace-modules.weather-forecast-card
- image_optim
- bat-extras.prettybat
- immich-cli
- element-call
- it-tools
- ghostfolio
- jxscout
- katex
- kulala-fmt
- lessc
- matrix-authentication-service
- matrix-hookshot
- memos
- iocsearcher
- lemmy-ui
- discourseAllPlugins
- discourse
- nezha-theme-user
- ni
- bookorbit
- obsidian-headless
- nezha
- openlist
- oxlint
- basedpyright
- pnpm-fixup-state-db
- pnpm_11_latest
- pgrok
- pocket-id
- prettier
- prettier-plugin-tailwindcss
- prisma_7
- nixpkgs-openjdk-updater
- pyright
- prometheus
- papra
- deltachat-desktop
- codechecker
- codechecker-unwrapped
- feishin
- python313Packages.nexusrpc
- python313Packages.temporalio
- python313Packages.spdx-python-model
- aonsoku
- python314Packages.iocsearcher
- python314Packages.nexusrpc
- karakeep
- python314Packages.docx2python
- python314Packages.temporalio
- python314Packages.shacl2code
- python314Packages.types-lxml
- python313Packages.docx2python
- qwen-code
- python314Packages.trailbase
- python314Packages.spdx-python-model
- freetube
- rmfakecloud
- python313Packages.types-lxml
- rustfs
- python313Packages.iocsearcher
- sing-box-dashboard
- porn-vault
- python313Packages.trailbase
- sketchybar-app-font
- python313Packages.shacl2code
- sbom-cve-check
- sql-formatter
- readest
- stylelint-lsp
- sub-store
- sub-store-frontend
- svgo
- synchrony
- tabby-agent
- stoat-desktop
- styx
- sparkle
- signal-desktop
- taler-wallet-core
- taze
- tests.pnpm.opencloud.idp-web
- tests.pnpm.opencloud.web
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs
- tinyauth
- trailbase
- tranquil-pds-frontend
- r2modman
- clash-verge-rev
- deadlock-mod-manager
- ttnn-visualizer
- upbrr
- chiri
- vscode-extensions.ms-python.vscode-pylance
- helixnotes
- umami
- vtsls
- your_spotify
- taler-merchant
- vimPlugins.nvim-vtsls
- immich
- wox
- murmure
- waypaper-engine
- taler-mdb
- taler-sync
- netbird-ui
- renovate
- rayburst
- taler-challenger
- sone
- esphome-device-builder
- vscode-extensions.oxc.oxc-vscode
- siyuan
- python314Packages.django-filingcabinet
- python313Packages.django-filingcabinet
- froide
- froide-govplan
- python313Packages.optuna-dashboard
- twemoji-color-font-src

---

Error logs: `x86_64-linux`

deadlock-mod-manager-cef
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing tauriBuildHook
/build/source/apps/desktop /build/source
cargo-tauri.hook cargoFlags: -j 6 --target x86_64-unknown-linux-gnu --offline --profile release --no-default-features --features=cef\,match-sync
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu --features cef --config src-tauri/tauri.cef.conf.json
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.11.5) : @tauri-apps/api (v2.12.4)
tauri-plugin-clipboard-manager (v2.3.2) : @tauri-apps/plugin-clipboard-manager (v2.5.0)
tauri-plugin-log (v2.8.0) : @tauri-apps/plugin-log (v2.10.1)
tauri-plugin-updater (v2.10.1) : @tauri-apps/plugin-updater (v2.14.0)
tauri-plugin-dialog (v2.7.1) : @tauri-apps/plugin-dialog (v2.8.3)
tauri-plugin-deep-link (v2.4.9) : @tauri-apps/plugin-deep-link (v2.6.2)
tauri-plugin-fs (v2.5.1) : @tauri-apps/plugin-fs (v2.7.1)
tauri-plugin-process (v2.3.1) : @tauri-apps/plugin-process (v2.4.0)
tauri-plugin-http (v2.5.9) : @tauri-apps/plugin-http (v2.8.3)
tauri-plugin-os (v2.3.2) : @tauri-apps/plugin-os (v2.4.0)
tauri-plugin-store (v2.4.3) : @tauri-apps/plugin-store (v2.5.0)
tauri-plugin-opener (v2.5.4) : @tauri-apps/plugin-opener (v2.7.2)</pre>

n8n
<pre>[ERR_PNPM_OUTDATED_LOCKFILE] Cannot install with &quot;frozen-lockfile&quot; because pnpm-lock.yaml is not up to date with &lt;ROOT&gt;/package.json

Note that in CI environments this setting is true by default. If you still need to run install in such cases, use &quot;pnpm install --no-frozen-lockfile&quot;

  Failure reason:
  specifiers in the lockfile don&#x27;t match specifiers in package.json:
* 1 dependencies are mismatched:
  - yaml (lockfile: catalog:, manifest: 2.8.3)

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found &#x27;pnpm&#x27; with version &#x27;11.29.1&#x27;
</pre>

gitify
<pre>[ERR_PNPM_OUTDATED_LOCKFILE] Cannot install with &quot;frozen-lockfile&quot; because pnpm-lock.yaml is not up to date with &lt;ROOT&gt;/package.json

Note that in CI environments this setting is true by default. If you still need to run install in such cases, use &quot;pnpm install --no-frozen-lockfile&quot;

  Failure reason:
  specifiers in the lockfile don&#x27;t match specifiers in package.json:
* 1 dependencies are mismatched:
  - vitest (lockfile: catalog:, manifest: 5.0.4)

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found &#x27;pnpm&#x27; with version &#x27;11.29.1&#x27;
</pre>

vue-language-server
<pre>node_modules/.pnpm/conventional-changelog-writer@9.3.0/node_modules/conventional-changelog-writer/dist/cli/index.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/7phivgbpbdd1dd1ckg21gyyxqy6dyjgq-nodejs-slim-24.22.3/bin/node&quot;
node_modules/.pnpm/acorn@8.17.0/node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/7phivgbpbdd1dd1ckg21gyyxqy6dyjgq-nodejs-slim-24.22.3/bin/node&quot;
node_modules/.pnpm/vscode-languageserver@9.0.1/node_modules/vscode-languageserver/bin/installServerIntoExtension: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/7phivgbpbdd1dd1ckg21gyyxqy6dyjgq-nodejs-slim-24.22.3/bin/node&quot;
node_modules/.pnpm/@volar+typescript@2.4.30_typescript-native-bridge@6.0.3-bridge.16.tsgo.7.0.2/node_modules/@volar/typescript/node_modules/.bin/tsc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0pyz2yqh3dicxn8sgiqgbvp052rxm42h-bash-5.3p20/bin/sh&quot;
node_modules/.pnpm/@volar+typescript@2.4.30_typescript-native-bridge@6.0.3-bridge.16.tsgo.7.0.2/node_modules/@volar/typescript/node_modules/.bin/tsserver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0pyz2yqh3dicxn8sgiqgbvp052rxm42h-bash-5.3p20/bin/sh&quot;
node_modules/.pnpm/eslint@10.7.0/node_modules/eslint/bin/eslint.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/7phivgbpbdd1dd1ckg21gyyxqy6dyjgq-nodejs-slim-24.22.3/bin/node&quot;
Finished pnpmConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
$ tsc -b packages/language-server
▎ TNB ACTIVE — `typescript` is the tsgo-backed fork
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Scope: all 3 workspace projects
[ERR_PNPM_OUTDATED_LOCKFILE] Cannot install with &quot;frozen-lockfile&quot; because pnpm-lock.yaml is not up to date with &lt;ROOT&gt;/extensions/vscode/package.json

Note that in CI environments this setting is true by default. If you still need to run install in such cases, use &quot;pnpm install --no-frozen-lockfile&quot;

  Failure reason:
  Linked workspace package &quot;@vue/language-core&quot; (unknown) does not satisfy range &quot;workspace:*&quot;</pre>
