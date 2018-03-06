From: "tiramiseb" <tiramiseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nodePackages vue-cli: init at 2.9.3
Date: Tue, 06 Mar 2018 20:22:44 +0000
Message-ID: <36391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36391
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Being able to use install vue-cli as a nix package...

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I have done this change according to https://nixos.org/nixpkgs/manual/#node.js-packages. Multiple other packages versions would be changed too, I don't know if it is okay to do it like that.

I could instead create a regular package like the one for yarn (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/yarn/default.nix) and, if it is the right way to do it, I should be able to do so. However, I don't even understand why yarn is a separate package and not a nodePackage...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36391
base-commit: 113f0ff3b1b185db99250e6a14b7ae53019ad75b
