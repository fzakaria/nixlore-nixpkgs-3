From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] onnx: 1.6.0 -> 1.7.0
Date: Mon, 11 May 2020 19:04:09 +0000
Message-ID: <87616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87616
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to most recently released version. Also respect $NIX_BUILD_CORES now that the upstream build has a way to do so.

---

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
 - *No reverse dependencies*
- [x] Tested execution of all binary files (usually in `./result/bin/`)
 - *No executables of interest*
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/fxi0ajklnlqqsk2sbjbf8w6ai6vmrw0z-python3.7-onnx-1.6.0          336450424
/nix/store/wls15nm3zgrw19pkw71asz2cp8gxla05-python3.7-onnx-1.7.0          340229832
```
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87616
base-commit: 1d5390bee10e16a78c8180584f7d3472e0f5a216
