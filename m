From: "juk0de" <juk0de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord: fails to launch (java error)
Date: Wed, 16 Dec 2026 17:27:45 +0000
Message-ID: <603287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603287
X-GitHub-Login: juk0de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Launching discord fails with a Javascript error. Worked a few days ago.

### Steps to reproduce

Upgrade to latest stable. Launch Discord.

### Minimal reproducer
```nix

```
### Expected behaviour

Discord should launch successfully.

### Screenshots

https://github.com/user-attachments/assets/4acf57c9-6432-456f-b3ac-40ee06878813

### Relevant log output
```console
[Nix] Disabling updates already done
Discord 1.0.171
App ready
(node:358127) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
(Use `Discord --trace-deprecation ...` to show where the warning was created)
Starting app.
Starting updater.
splashScreen.initSplash(false)
splashScreen.launchMainWindow: false
fatal: Error: Cannot find module 'discord_desktop_core'
Require stack:
- /nix/store/baivf1spmvgyhvfsb477mnf6jm8a6yfi-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js
Error: Cannot find module 'discord_desktop_core'
Require stack:
- /nix/store/baivf1spmvgyhvfsb477mnf6jm8a6yfi-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js
    at node:internal/modules/cjs/loader:1571:15
    at Module._resolveFilename (node:electron/js2c/browser_init:1:143908)
    at wrapResolveFilename (node:internal/modules/cjs/loader:1125:27)
    at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1149:10)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1176:12)
    at Module._load (node:internal/modules/cjs/loader:1348:5)
    at wrapModuleLoad (node:internal/modules/cjs/loader:268:19)
    at Module.require (node:internal/modules/cjs/loader:1681:12)
    at EventEmitter.<anonymous> (/nix/store/baivf1spmvgyhvfsb477mnf6jm8a6yfi-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js:10:14604)
    at EventEmitter.wrapper (node:events:639:12)
WARNING: radv is not a conformant Vulkan implementation, testing use only.
blackbox: 12/16/2026, 6:22:21 PM GMT+1 0
```
### Additional context

_No response_

### System metadata

 -  system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 26.11 (Zokor), 26.11.20261215.1a16474`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/qibg7f1b28b08bib795qxwqvqfbjg50a-source`

### Notify maintainers

@Artturin @4evy @Infinidoge @jopejoe1 @Scrumplex @sophiebsw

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
GitHub: https://github.com/NixOS/nixpkgs/issues/603287
