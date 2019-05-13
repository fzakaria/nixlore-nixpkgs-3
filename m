From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wf-recorder: unstable-2019-04-21 -> 0.1
Date: Mon, 13 May 2019 16:04:45 +0000
Message-ID: <61460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61460
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/ammen99/wf-recorder/compare/ddb96690556371007e316577ed1b14f0cb62e13c...65a29cbdf4c4c3930aa92816edf224f3ce5d385b

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @CrazedProgrammer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61460
base-commit: e6c20879f60d55fad2b8433a2e3f690e58560984
