From: "kyrias" <kyrias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] inter-ui: refactored to make the fetchzip hash match upstream zip
Date: Mon, 19 Nov 2018 22:01:19 +0000
Message-ID: <50794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50794
X-GitHub-Login: kyrias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This makes it less of a PITA to update, since otherwise you essentially need to try and fail to build the package to get the proper hash.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50794
base-commit: f9bb8fbbd23a0d9149c0cc2814fc56717ddbaa90
