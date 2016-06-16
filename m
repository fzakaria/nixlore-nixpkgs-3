From: "swarren83" <swarren83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gocd service: init at 16.5.0
Date: Thu, 16 Jun 2016 14:34:30 +0000
Message-ID: <16273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16273
X-GitHub-Login: swarren83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Initial build of GoCD services which include server and agent packages.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
  - Used `nix-build` to run tests.
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---

This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/16273)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16273
base-commit: 575e0e27b146ea20b4d5274ea496e5d838e39273
