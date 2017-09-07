From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] calligra: 2.9.11 -> 3.0.1
Date: Thu, 07 Sep 2017 05:38:51 +0000
Message-ID: <29068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29068
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update Calligra to 3.0.1 which uses KF5

Kexi has been split off and is now its own package.

Due to the fact that Author, Braindump, Flow, and Stage were removed (Flow and Stage are planned to be added back in) I have kept 2.9.11 under the `calligra2` attribute. It can be removed when `kde4` is.

I have not used Calligra much so it would be good to have someone who uses it regularly give this a try before merging.

Resolves #22966

cc @Phreedom @ebzzry

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29068
base-commit: 0504dd6fb092a827d768b95000f491a3b14dbb42
