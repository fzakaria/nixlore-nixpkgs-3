From: "cdyson37" <cdyson37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xpra does not build
Date: Mon, 22 Jul 2019 16:43:27 +0000
Message-ID: <65272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65272
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
xpra fails to build in unstable.

**To Reproduce**
```
$ nix-build -E 'import <nixpkgs> {}' -A xpra
error: opencv-2.4.13 not supported for interpreter python3.7
(use '--show-trace' to show detailed location information)
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-957.el7.x86_64, CentOS Linux, 7 (Core)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(nix): `"nixpkgs-19.09pre186326.62cb4f72282"`
 - nixpkgs: `/home/nix/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: xpra
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65272
