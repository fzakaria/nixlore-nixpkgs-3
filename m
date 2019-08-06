From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc/stdenv: document meson variables
Date: Tue, 06 Aug 2019 01:59:34 +0000
Message-ID: <66147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66147
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Before:
![Screenshot from 2019-08-05 21 56 45](https://user-images.githubusercontent.com/28888242/62505764-0369fd80-b7cc-11e9-9cd9-1c8f53421f53.png)

After:
![Screenshot from 2019-08-05 21 55 11](https://user-images.githubusercontent.com/28888242/62505772-082eb180-b7cc-11e9-8a70-0c82598e7df0.png)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

:sparkling_heart: For @grahamc for helping me in IRC really quickly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66147
base-commit: 17fb9ffdda0eba2a613e29e135070df20578e768
