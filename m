From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "rustc: 1.31.0 -> 1.32.0"
Date: Thu, 07 Feb 2019 10:26:36 +0000
Message-ID: <55379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55379
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

This reverts commit 56dba36eb5bc783c314d0fa627585cab42cebe7a. It breaks some packages and a version of the update with fixes applied (https://github.com/NixOS/nixpkgs/pull/54323) is already in staging.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55379
base-commit: 96b66178f1f870aeec5227002cec7084a70730fd
