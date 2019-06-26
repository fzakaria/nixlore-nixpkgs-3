From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qmapshack: 1.12.3 -> 1.13.0
Date: Wed, 26 Jun 2019 21:29:32 +0000
Message-ID: <63830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63830
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Changelog](https://bitbucket.org/maproom/qmapshack/src/default/changelog.txt):

> V 1.13.0
> * Live GPS data
> * Add waypoint summary to project details
> * Route history is buggy and causes data loss when auto-routing is enabled
> * Suppress ascent/descent if wrong
> * Partially: Support for PROJ 6.0.0
> * Add Geocaching Attributes
> * Mega-fancy tour description on screen
> * Project Details: Add track points with additional information to lists
> * Garmin Map: Fixing elevation marks
> * Waypoint: copy coordinate to clipboard

Patches originated from:
* [FindPROJ4.patch](https://bitbucket.org/maproom/qmapshack/src/default/FindPROJ4.patch)
* [FindQuaZip5.patch](https://bitbucket.org/maproom/qmapshack/src/default/FindQuaZip5.patch)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63830
base-commit: 3062e9265724438c4a675bc80cba887206dd875f
