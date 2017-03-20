From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang multilib? "clang -m32" on 64bit NixOS?
Date: Mon, 20 Mar 2017 19:19:17 +0000
Message-ID: <24136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24136
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Does NixOS support creating (perhaps with a wrapper/override) a multilib-capable 'clang'?

### Steps to reproduce

No steps to reproduce, but my steps were something like:

* Want to build 32bit code on 64bit system
* Notice that "gcc_multi" exists
* Notice that "clang_multi" does not
* Try and fail a few times to convince clang to find multilib bits (bonus points if this can be done by putting together appreciate environment instead of recompiling)
* Hope someone has sorted this out previously and file an issue to discuss

:innocent:

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24136
