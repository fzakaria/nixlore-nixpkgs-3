From: "maggesi" <maggesi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hol_light: 2017-07-06 -> 2018-09-30
Date: Fri, 05 Oct 2018 14:42:21 +0000
Message-ID: <47918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47918
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, handle compatibility with newer versions of OCaml (depend on num
library as needed).

###### Motivation for this change

- Update HOL Light to the latest distributed version.
- Make HOL Light work with recent versions of OCaml (including the current default version).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@vbgl, @thoughtpolice: you are welcome to revise these changes and contribute improvements.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47918
base-commit: 730dac1d7bccd4f4d540c780fc94133807757493
