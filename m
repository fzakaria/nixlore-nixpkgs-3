From: "blast-hardcheese" <blast-hardcheese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Bumping dhall
Date: Sun, 03 Jun 2018 07:49:25 +0000
Message-ID: <41404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41404
X-GitHub-Login: blast-hardcheese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There's a new feature in dhall-json that permits a wide variety of use cases (see https://github.com/dhall-lang/dhall-json/issues/27 )

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I'm unsure how to test this, but I'm willing to do the work. I was unable to find consistent documentation other than some references to "Hydra just builds things automatically".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41404
base-commit: 4ae5f8a92aa1e8ae21c3e40d5cbb29fae424de1b
