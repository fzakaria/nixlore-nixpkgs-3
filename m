From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghcjsHEAD: Bump ghcjs and ghcjs-boot revisions
Date: Sat, 23 Sep 2017 14:10:11 +0000
Message-ID: <29696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29696
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There have been a number of bugfixes and the PRs that forced nixpkgs to not track upstream have been merged.

###### Things done

* Switch `ghcjs` and `ghcjs-boot` back to tracking the upstream repos and update them to the newest revision.
* Regenerate `head_stage2.nix`.
* Remove parts of `ghcjs.patch` that are now in upstream ghcjs.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This should probably go together with #29586 and it supercedes #29564.

cc @peti @basvandijk

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29696
base-commit: 08b09fdc5cff4249c9986f2403d2e4cea6e62feb
