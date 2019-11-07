From: "cptrodolfox" <cptrodolfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hapistrano is broken
Date: Thu, 07 Nov 2019 15:45:51 +0000
Message-ID: <72983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72983
X-GitHub-Login: cptrodolfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The hapistrano package is broken, the package building fails at the testing phase.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA haskellPackages.hapistrano

**Expected behavior**
Hapistrano should be installed.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(warellano): `"nixpkgs-20.03pre199995.895874d2145"`
 - nixpkgs: `/Users/warellano/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72983
