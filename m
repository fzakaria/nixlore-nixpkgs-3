From: "daanturo" <daanturo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: filen-desktop: TypeError: electron_1.app.isUnityRunning is not a function
Date: Thu, 17 Dec 2026 09:49:02 +0000
Message-ID: <603611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603611
X-GitHub-Login: daanturo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Electron error when running filen-desktop 3.0.53. On both stable 26.11 and unstable.

### Steps to reproduce

Run `filen-desktop` on the shell.

### Minimal reproducer
```nix

```
### Expected behaviour

`filen-desktop` starts normally.

### Screenshots

_No response_

### Relevant log output
```console
App threw an error during load
TypeError: electron_1.app.isUnityRunning is not a function
    at new FilenDesktop (/nix/store/9hr6vnlxg43p2j3w5hf7i941i6b32zfh-filen-desktop-3.0.53/share/filen-desktop/resources/app.asar/dist/index.js:90:77)
    at Object.<anonymous> (/nix/store/9hr6vnlxg43p2j3w5hf7i941i6b32zfh-filen-desktop-3.0.53/share/filen-desktop/resources/app.asar/dist/index.js:451:21)
    at Module._compile (node:internal/modules/cjs/loader:1937:14)
    at Object..js (node:internal/modules/cjs/loader:2070:10)
    at Module.load (node:internal/modules/cjs/loader:1658:32)
    at Module._load (node:internal/modules/cjs/loader:1450:12)
    at wrapModuleLoad (node:internal/modules/cjs/loader:268:19)
    at loadCJSModuleWithModuleLoad (node:internal/modules/esm/translators:378:15)
    at ModuleWrap.<anonymous> (node:internal/modules/esm/translators:246:9)
    at ModuleJob.run (node:internal/modules/esm/module_job:561:25)
A JavaScript error occurred in the main process
Uncaught Exception:
TypeError: electron_1.app.isUnityRunning is not a function
    at new FilenDesktop (/nix/store/9hr6vnlxg43p2j3w5hf7i941i6b32zfh-filen-desktop-3.0.53/share/filen-desktop/resources/app.asar/dist/index.js:90:77)
    at Object.<anonymous> (/nix/store/9hr6vnlxg43p2j3w5hf7i941i6b32zfh-filen-desktop-3.0.53/share/filen-desktop/resources/app.asar/dist/index.js:451:21)
    at Module._compile (node:internal/modules/cjs/loader:1937:14)
    at Object..js (node:internal/modules/cjs/loader:2070:10)
    at Module.load (node:internal/modules/cjs/loader:1658:32)
    at Module._load (node:internal/modules/cjs/loader:1450:12)
    at wrapModuleLoad (node:internal/modules/cjs/loader:268:19)
    at loadCJSModuleWithModuleLoad (node:internal/modules/esm/translators:378:15)
    at ModuleWrap.<anonymous> (node:internal/modules/esm/translators:246:9)
    at ModuleJob.run (node:internal/modules/esm/module_job:561:25)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 27.05 (Axolotl), 27.05.20261215.0e38b80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/b9h09y6p4ryyz786k43i75gn4rfhmb83-source`

### Notify maintainers

@smissingham @kashw2

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603611
