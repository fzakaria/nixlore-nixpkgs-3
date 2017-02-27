From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zero Hydra Failures for 17.03
Date: Mon, 27 Feb 2017 23:22:18 +0000
Message-ID: <23253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23253
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have ~100 failing jobs on hydra:
https://hydra.nixos.org/jobset/nixos/release-17.03

I'm hoping for a big effort from all contributors and maintainers to get this down to **zero** for the release at the end of march.

I'll be updating this issue with further information continuously.

Off we go on a sprint to making 17.03 the best release possible!
Hydra jobset: http://hydra.nixos.org/jobset/nixos/release-17.03
Evaluation: http://hydra.nixos.org/eval/1344293
- [ ] [nixos.tests.gnome3-gdm.i686-linux](http://hydra.nixos.org/build/50778211)
  - maintainers: @lethalman
- [ ] [nixos.tests.gnome3-gdm.x86_64-linux](http://hydra.nixos.org/build/50778272)
  - maintainers: @lethalman
- [ ] [nixos.tests.quagga.i686-linux](http://hydra.nixos.org/build/50762888)
  - maintainers: @tavyc
- [ ] [nixos.tests.quagga.x86_64-linux](http://hydra.nixos.org/build/50762970)
  - maintainers: @tavyc
- [ ] [nixos.tests.virtualbox.net-hostonlyif](http://hydra.nixos.org/build/50780628)
  - maintainers: @aszlig, @wkennington
- [ ] [nixos.tests.virtualbox.systemd-detect-virt](http://hydra.nixos.org/build/50780280)
  - maintainers: @aszlig, @wkennington
- [ ] [nixpkgs.aliceml.x86_64-linux](http://hydra.nixos.org/build/50710124)
  - maintainers: @doublec
- [ ] [nixpkgs.boomerang.x86_64-linux](http://hydra.nixos.org/build/50714619)
- [ ] [nixpkgs.cabal2nix.i686-linux](http://hydra.nixos.org/build/50711693)
  - maintainers: @peti
- [ ] [nixpkgs.clisp-tip.i686-linux](http://hydra.nixos.org/build/50717959)
  - maintainers: @7c6f434c, @tohl
- [ ] [nixpkgs.clisp-tip.x86_64-linux](http://hydra.nixos.org/build/50722188)
  - maintainers: @7c6f434c, @tohl
- [ ] [nixpkgs.crystal.i686-linux](http://hydra.nixos.org/build/50709987)
  - maintainers: @mingchuan
- [ ] [nixpkgs.freestyle.x86_64-linux](http://hydra.nixos.org/build/50702809)
- [ ] [nixpkgs.fstar.i686-linux](http://hydra.nixos.org/build/50708423)
- [ ] [nixpkgs.fstar.x86_64-linux](http://hydra.nixos.org/build/50708758)
- [ ] [nixpkgs.gcsfuse.i686-linux](http://hydra.nixos.org/build/50725054)
  - maintainers: @ehmry, @lethalman
- [ ] [nixpkgs.ghdl_llvm.x86_64-linux](http://hydra.nixos.org/build/50715681)
  - maintainers: @viric
- [ ] [nixpkgs.glance.i686-linux](http://hydra.nixos.org/build/50716879)
  - maintainers: @chaoflow, @domenkozar
- [ ] [nixpkgs.guileLint.x86_64-linux](http://hydra.nixos.org/build/50706663)
- [ ] [nixpkgs.haskell.compiler.integer-simple.ghc802.x86_64-linux](http://hydra.nixos.org/build/50718674)
  - maintainers: @marcweber, @andres, @peti
- [ ] [nixpkgs.hawkthorne.x86_64-linux](http://hydra.nixos.org/build/50724084)
  - maintainers: @campadrenalin
- [ ] [nixpkgs.hydra.i686-linux](http://hydra.nixos.org/build/50761956)
  - maintainers: @domenkozar
- [ ] [nixpkgs.ispc.x86_64-linux](http://hydra.nixos.org/build/50707048)
  - maintainers: @aristid
- [ ] [nixpkgs.jclasslib.x86_64-linux](http://hydra.nixos.org/build/50723928)
- [ ] [nixpkgs.julia-git.x86_64-linux](http://hydra.nixos.org/build/50716068)
  - maintainers: @7c6f434c 
- [ ] [nixpkgs.keystone.i686-linux](http://hydra.nixos.org/build/50706163)
  - maintainers: @chaoflow, @domenkozar
- [ ] [nixpkgs.libsingular.i686-linux](http://hydra.nixos.org/build/50451336)
  - maintainers: @7c6f434c 
- [ ] [nixpkgs.linuxPackages_chromiumos_3_14.ixgbevf.x86_64-linux](http://hydra.nixos.org/build/50723945)
- [ ] [nixpkgs.linuxPackages_chromiumos_3_14.virtualboxGuestAdditions.x86_64-linux](http://hydra.nixos.org/build/50704308)
  - maintainers: @svanderburg
- [ ] [nixpkgs.linuxPackages_chromiumos_3_18.e1000e.x86_64-linux](http://hydra.nixos.org/build/50704072)
- [ ] [nixpkgs.linuxPackages_chromiumos_3_18.ixgbevf.x86_64-linux](http://hydra.nixos.org/build/50719145)
- [ ] [nixpkgs.linuxPackages_chromiumos_latest.e1000e.x86_64-linux](http://hydra.nixos.org/build/50721295)
- [ ] [nixpkgs.linuxPackages_chromiumos_latest.ixgbevf.x86_64-linux](http://hydra.nixos.org/build/50705502)
- [ ] [nixpkgs.manticore.x86_64-linux](http://hydra.nixos.org/build/50444211)
- [ ] [nixpkgs.maxima-ecl.i686-linux](http://hydra.nixos.org/build/50714167)
  - maintainers: @peti
- [ ] [nixpkgs.maxima-ecl.x86_64-linux](http://hydra.nixos.org/build/50702810)
  - maintainers: @peti
- [ ] [nixpkgs.ncbi_tools.x86_64-linux](http://hydra.nixos.org/build/50446660)
- [ ] [nixpkgs.panomatic.x86_64-linux](http://hydra.nixos.org/build/50704587)
- [ ] [nixpkgs.qt-gstreamer.x86_64-linux](http://hydra.nixos.org/build/50714696)
- [ ] [nixpkgs.qt_gstreamer.x86_64-linux](http://hydra.nixos.org/build/50704321)
- [ ] [nixpkgs.r3rs.x86_64-linux](http://hydra.nixos.org/build/50434393)
- [ ] [nixpkgs.r4rs.x86_64-linux](http://hydra.nixos.org/build/50446512)
- [ ] [nixpkgs.r5rs.x86_64-linux](http://hydra.nixos.org/build/50438506)
- [ ] [nixpkgs.rustBeta.rustc.i686-linux](http://hydra.nixos.org/build/50706193)
  - maintainers: @madjar, @cstrahan, @wizeman, @globin, @havvy, @wkennington, @retrry
- [ ] [nixpkgs.sage.x86_64-linux](http://hydra.nixos.org/build/50722798)
- [ ] [nixpkgs.sitecopy.x86_64-linux](http://hydra.nixos.org/build/50705687)
- [ ] [nixpkgs.telepathy_rakia.x86_64-linux](http://hydra.nixos.org/build/50709871)
- [ ] [nixpkgs.ultrastardx.x86_64-linux](http://hydra.nixos.org/build/50706146)
- [ ] [nixpkgs.vimiv.i686-linux](http://hydra.nixos.org/build/50706364)
  - maintainers: @chaoflow, @domenkozar
- [ ] [nixpkgs.wxmupen64plus.x86_64-linux](http://hydra.nixos.org/build/50720542)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23253
