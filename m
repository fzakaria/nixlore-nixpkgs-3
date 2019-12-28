From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iosevka: 2.3.2 -> 2.3.3
Date: Sat, 28 Dec 2019 15:56:20 +0000
Message-ID: <76612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76612
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Update Iosevka to latest version. I have also updated `package.json` versions when a version matching the constraint was already present in nixpkgs. This is not the case with `otfcc-ttcize`. I don't know if there are tools to help this kind of update (or if this is necessary). Compared to upstream `package.json` file, there are dependencies missing, but they were already missing in 2.3.2.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @babariviere, @rileyinman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76612
base-commit: 8bd736c7891899b5a4b7b1208e817fe11daf7ce2
