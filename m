From: "al1h3n" <al1h3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gopeed: Unable to initialize Gopeed runtime.
Date: Sun, 20 Dec 2026 17:03:28 +0000
Message-ID: <605122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605122
X-GitHub-Login: al1h3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When gopeed is installed via `nix-shell -p gopeed` or added to home/environment.packages and then opened, an error code occurs in gopeed window.

https://github.com/user-attachments/assets/a545a91d-4c37-4fba-85f3-c206ad94e0de

### Steps to reproduce

That bug is reproducable almost anywhere. Just add gopeed to your list of packages. E.g. in my repo with nixOS configurations (https://github.com/al1h3n/molnixos/blob/main/modules/home/registry.nix, utilities line -> gopeed package) it works even though I literally didn't touch or edit anything in package.

### Minimal reproducer
```nix

```
### Expected behaviour

A regular gopeed window with UI was supposed to occur.

### Screenshots

https://github.com/user-attachments/assets/0ddaec1b-cf61-482d-a4a5-e8077ab2b5cf

### Relevant log output
```console
When launching from terminal:
(com.gopeed.gopeed:24612): Atk-CRITICAL **: 22:01:42.942: atk_socket_embed: assertion 'plug_id != NULL' failed
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9-cachyos-lto, MolnixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/ylp7amg8n56i7r2f183sl0c558wgyir1-source`

### Notify maintainers

@rntpts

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
GitHub: https://github.com/NixOS/nixpkgs/issues/605122
