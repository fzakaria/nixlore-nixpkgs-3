From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-6_x: 6.2.0 -> 6.2.2
Date: Sat, 18 Jun 2016 18:20:08 +0000
Message-ID: <16314.c226957235@nixpkgs.nixlore.dev>
In-Reply-To: <16314@nixpkgs.nixlore.dev>
References: <16314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16314#issuecomment-226957235
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails with a `no space left on device` error. Could someone with write access to the repo retrigger the build? (see: http://stackoverflow.com/questions/17606874/trigger-a-travis-ci-rebuild-without-pushing-a-commit)

```
unpacking sources
unpacking source archive /nix/store/h71z0qxxg5k2pb5nbai7hww4zd8cxi76-node-v6.2.2.tar.xz
tar: node-v6.2.2/deps/npm/node_modules/validate-npm-package-license/node_modules/spdx-expression-parse/parser.generated.js: Wrote only 6144 of 10240 bytes
tar: node-v6.2.2/deps/npm/node_modules/validate-npm-package-license/node_modules/spdx-expression-parse/README.md: Cannot write: No space left on device
tar: node-v6.2.2/deps/npm/node_modules/validate-npm-package-license/node_modules/spdx-expression-parse/node_modules/spdx-license-ids/LICENSE: Cannot write: No space left on device
tar: node-v6.2.2/deps/npm/node_modules/validate-npm-package-license/node_modules/spdx-expression-parse/node_modules/spdx-license-ids/package.json: Cannot write: No space left on device
tar: node-v6.2.2/deps/npm/node_modules/validate-npm-package-license/node_modules/spdx-expression-parse/node_modules/spdx-license-ids/README.md: Cannot write: No space left on device
tar: node-v6.2.2/deps/npm/node_modules/validate-npm-package-license/node_modules/spdx-expression-parse/node_modules/spdx-license-ids/spdx-license-ids.json: Cannot write: No space left on device
...
```
