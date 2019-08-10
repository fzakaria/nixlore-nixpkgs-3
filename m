From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scons: 3.1.0 -> 3.1.1
Date: Sat, 10 Aug 2019 11:58:28 +0000
Message-ID: <66433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66433
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~WIP, currently testing the rebuilds (but should most likely be fine).~~

Rebuilds look fine (the two failed packages require manual steps and are simply skipped):
```
2 package failed to build:
d1x-rebirth-full d2x-rebirth-full

90 package were build:
aj-snapshot alfred aspcud bombono cabal2nix carla chaps d1x_rebirth dep2nix digikam endless-sky faust2jack faust2jaqt fceux ffado gambatte gitAndTools.gitFull gitAndTools.gitSVN gitAndTools.svn-all-fast-export gitAndTools.svn2git giv godot goxel gpredict gpsd gringo gtk-recordmydesktop hammer hydra jack1 jack2 jackmix jackmix_jack1 kdeApplications.marble kexi libsForQt5.kreport libsForQt511.kreport lsp-plugins ltc-tools luppp lutris lutris-free lutris-unwrapped marathon mesos mixxx mongodb muse mypaint nix-prefetch-scripts nix-prefetch-svn nix-update-source nsis opam opam_1_2 perl528Packages.SVNSimple perl530Packages.SVNSimple pingus pulseeffects python27Packages.pysvn qlandkartegt qt-recordmydesktop rabbitvcs rapidsvn rhvoice rmlint scons serf shotcut sonic-pi spark subversion subversion19 subversionClient subversion_1_10 svnfs swift-im swiften tambura tdm tetraproc the-powder-toy urjtag vcstool vdrift vdrift-bin viking xboxdrv xsettingsd ydiff
```
Announcement:
https://scons.org/scons-311-is-available.html

Changelog:
https://raw.githubusercontent.com/SConsProject/scons/rel_3.1.1/src/CHANGES.txt

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66433
base-commit: 37b402be1966e3f2718314b6d0b1f5cd5db06ef8
