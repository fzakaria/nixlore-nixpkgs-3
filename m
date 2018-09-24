From: "bandali" <bandali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] alloy: add alloy5 and take maintainership
Date: Mon, 24 Sep 2018 05:20:36 +0000
Message-ID: <47262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47262
X-GitHub-Login: bandali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add alloy5 (currently, 5.0.0.1), update homepage and downloadPage, and
take maintainership of the package.

###### Motivation for this change

I've started using `alloy` for my research, and noticed that the package was orphaned a while ago, and that alloy 5 wasn't available on nixpkgs. So I thought I'd change that :slightly_smiling_face:

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is my first ever contribution to nixpkgs, please feel free to point out any mistakes and/or areas of improvement.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47262
base-commit: cbc609ca8c1de13ecf300c52e778f2abc74b8d24
