From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm-lockfile-fix: fix Python metadata version mismatch
Date: Sat, 26 Dec 2026 20:34:05 +0000
Message-ID: <607248.c8102655666@nixpkgs.nixlore.dev>
In-Reply-To: <607248@nixpkgs.nixlore.dev>
References: <607248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607248#issuecomment-8102655666
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 9b01fd7ae0eb2c2779582e490b708112f3407a8c → c626f2956891655667ce3f999e169113dfca42f4
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 9b01fd7ae0eb2c2779582e490b708112f3407a8c --head 8d8a7d3b8f6298758e3b752511ebc62f16a9f433 --patch 8d8a7d3b8f6298758e3b4
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ❌ · 1 package
- `pandoc-drawio-filter`

❌ → ❌ · 2 packages
- `rtl`
- `zmk-studio`

🚫 → 🚫 · 1 package
- `pandoc-drawio-filter.tests.example-doc`

✅ → ✅ · 24 packages (21 unique)
- `actions-languageserver`
- `bruno-cli.tests.help`
- `bruno-cli`
- `bruno`
- `duplicati`
- `garm-reconcile`
- `garm`
- `mattermostLatest`
- `mattermost`
- `mmctl.tests.mattermostWithTests` = `mattermost.tests.mattermostWithTests`
- `mmctl.tests.mattermost` = `mattermost.tests.mattermost` = `mattermostLatest.tests.mattermost`
- `mmctl`
- `niimblue`
- `opencommit`
- `openobserve`
- `plausible`
- `pm2`
- `protoc-gen-es`
- `snyk`
- `wiki-js_3.tests.v3`
- `wiki-js_3`

🚫 → ✅ · 9 packages
- `code-server.tests.code-server`
- `code-server`
- `drawio-headless`
- `drawio`
- `mattermostLatest.tests.mattermostWithTests`
- `plausible.tests.basic`
- `plausible.tests.declarative-admin-user`
- `python314Packages.mkdocs-drawio-exporter`
- `snyk.tests.version`

❌ → ✅ · 1 package
- `npm-lockfile-fix`

### `aarch64-linux`

🚫 → ❌ · 4 packages (2 unique)
- `mmctl.tests.mattermost` = `mattermost.tests.mattermost` = `mattermostLatest.tests.mattermost`
- `pandoc-drawio-filter`

❌ → ❌ · 2 packages
- `rtl`
- `zmk-studio`

🚫 → 🚫 · 1 package
- `pandoc-drawio-filter.tests.example-doc`

✅ → ✅ · 23 packages
- `actions-languageserver`
- `bruno-cli.tests.help`
- `bruno-cli`
- `bruno`
- `duplicati`
- `garm-reconcile`
- `garm`
- `mattermostLatest.tests.mattermostWithTests`
- `mattermostLatest`
- `mattermost`
- `mmctl`
- `niimblue`
- `opencommit`
- `openobserve`
- `plausible.tests.basic`
- `plausible.tests.declarative-admin-user`
- `plausible`
- `pm2`
- `protoc-gen-es`
- `snyk.tests.version`
- `snyk`
- `wiki-js_3.tests.v3`
- `wiki-js_3`

🚫 → ✅ · 7 packages (6 unique)
- `code-server.tests.code-server`
- `code-server`
- `drawio-headless`
- `drawio`
- `mmctl.tests.mattermostWithTests` = `mattermost.tests.mattermostWithTests`
- `python314Packages.mkdocs-drawio-exporter`

❌ → ✅ · 1 package
- `npm-lockfile-fix`

### `aarch64-darwin`

🚫 → ❌ · 1 package
- `pandoc-drawio-filter`

❌ → ❌ · 1 package
- `rtl`

🚫 → 🚫 · 1 package
- `pandoc-drawio-filter.tests.example-doc`

✅ → ✅ · 15 packages
- `actions-languageserver`
- `bruno-cli.tests.help`
- `bruno-cli`
- `bruno`
- `duplicati`
- `garm`
- `niimblue`
- `opencommit`
- `openobserve`
- `plausible`
- `pm2`
- `protoc-gen-es`
- `snyk`
- `wiki-js_3`
- `zmk-studio`

🚫 → ✅ · 5 packages
- `code-server`
- `drawio-headless`
- `drawio`
- `python314Packages.mkdocs-drawio-exporter`
- `snyk.tests.version`

❌ → ✅ · 1 package
- `npm-lockfile-fix`

🚫 → ❔ · 4 packages
- `code-server.tests.code-server`
- `plausible.tests.basic`
- `plausible.tests.declarative-admin-user`
- `wiki-js_3.tests.v3`
