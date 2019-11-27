From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networkmanager does not set pkgconfig path
Date: Wed, 27 Nov 2019 17:51:37 +0000
Message-ID: <74349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74349
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The networkmanager does not expose it's header files via the PKG_CONFIG_PATH

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-shell -p networkmanager --run 'echo $PKG_CONFIG_PATH'`

**Expected behavior**
It should print something including a path from networkmanager, instead it just prints nothing

**Additional context**
Add any other context about the problem here.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-23-generic, Ubuntu, 19.10 (Eoan Ermine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(maciej): `"nixpkgs-19.09.1320.4ad6f1404a8"`
 - nixpkgs: `/home/maciej/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: networkmanager
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74349
