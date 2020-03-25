From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.arrow: 0.15.4 -> 0.15.5
Date: Wed, 25 Mar 2020 19:16:07 +0000
Message-ID: <83370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83370
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Bump pythonPackages.arrow version.

Requirement for upcoming ``qiskit-ibmq-provider`` package #83320.

###### Things done

**NOTE: ``nixpkgs-review wip`` didn't find any dependent packages**, though there obviously are. I was able to find/build most of the dependencies manually. Partial list of dependent packages (think I got everything, but not 100% sure):
* topydo
* buku
* rapid-photo-downloader
* pythonPackages.django-q
* pythonPackages.jinja2_time
* pythonPackages.stravalib
* backblaze-b2
* pythonPackages.rainbowstream
* pythonPackages.construct
* pythonPackages.ics
* bonfire

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83370
base-commit: 3e1b5a3c79a19098f3ffd6d21a7e12d1f038f300
