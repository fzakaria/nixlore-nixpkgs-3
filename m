From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aporetic
Date: Fri, 25 Dec 2026 16:58:18 +0000
Message-ID: <607296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607296
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Try to build the aporetic (not the -bin) package.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358542816

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/0qp6sva71xpbwh2zvgh69w84wcpy0s32-source
source root is source
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/fp0bj01r0m4kazqlha0kfj7l6scyvp0z-aporetic-sans-1.2.0-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/fp0bj01r0m4kazqlha0kfj7l6scyvp0z-aporetic-sans-1.2.0-npm-deps
Installing dependencies
npm warn Unknown env config "nodedir". This will error in a future major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "platform". This will error in a future major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "arch". This will error in a future major version of npm. See `npm help npmrc` for supported config options.

added 375 packages, and audited 389 packages in 5s

117 packages are looking for funding
  run `npm fund` for details

found 0 vulnerabilities
patching script interpreter paths in node_modules
node_modules/verda/bin/verda: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/verda/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/eslint-config-prettier/build/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/otb-ttc-bundle/bin/otb-ttc-bundle: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/harfbuzzjs/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/mwcsb6byym2vjz1vy8996ii7pf7hnfds-bash-5.3p20/bin/bash"
node_modules/harfbuzzjs/build-subset.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/mwcsb6byym2vjz1vy8996ii7pf7hnfds-bash-5.3p20/bin/bash"
node_modules/eslint-plugin-import/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/escodegen/bin/escodegen.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/escodegen/bin/esgenerate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/astring/bin/astring: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/ts-command-line-args/dist/write-markdown.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/wawoff2/bin/woff2_compress.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/wawoff2/bin/woff2_decompress.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/pegjs/bin/pegjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/patel/bin/patel-c: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/unicoderegexp/extractRegExpsFromXRegExp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/traverse/examples/stringify.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/cross-spawn/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/uuid/dist/esm/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/9lsi14r6z4631kp1pay8rb5yzrs7d9ff-nodejs-27.0.0-alpha.0.5.0/bin/node"
npm warn Unknown env config "nodedir". This will error in a future major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "platform". This will error in a future major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "arch". This will error in a future major version of npm. See `npm help npmrc` for supported config options.
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
npm warn "ttf::aporetic-sans" is being parsed as a normal command line argument.
npm warn Unknown env config "nodedir". This will error in a future major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "platform". This will error in a future major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "arch". This will error in a future major version of npm. See `npm help npmrc` for supported config options.
npm error code EUNKNOWNCONFIG
npm error Unknown cli flag:
npm error   - --targets
npm error Run `npm help config` for supported options.
npm error Log files were not written due to an error writing to the directory: /nix/store/fp0bj01r0m4kazqlha0kfj7l6scyvp0z-aporetic-sans-1.2.0-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 27.05 (Axolotl), 27.05pre1139489.a349d4b3ce42`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/shi3hd2lfr3ami7d32grdfcki6k2d595-nixos/nixos`

### Notify maintainers

@DamienCassou

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607296
