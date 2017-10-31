From: "ahstro" <ahstro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elm-oracle: init at 1.1.1
Date: Tue, 31 Oct 2017 14:03:48 +0000
Message-ID: <31036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31036
X-GitHub-Login: ahstro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I want `elm-oracle`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I followed the instructions [here](https://nixos.org/nixpkgs/manual/#node.js-packages).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31036
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
