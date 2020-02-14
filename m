From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.imgaug: 0.4.0 - Fixed disabled/broken augmenters tests
Date: Fri, 14 Feb 2020 07:45:40 +0000
Message-ID: <80098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80098
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
pythonPackages.imgaug: 0.4.0 - Fixed disabled/broken augmenters tests
fixes disabled tests from : https://github.com/NixOS/nixpkgs/pull/79982
Tests pass post changes.
[imgaug_tests.txt](https://github.com/NixOS/nixpkgs/files/4203327/imgaug_tests.txt)

**Depends upon**: https://github.com/NixOS/nixpkgs/pull/80095

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
@CMCDragonkai @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80098
base-commit: 6f24be13ee1e28fb48dbd8cdc59edbf51633cbec
