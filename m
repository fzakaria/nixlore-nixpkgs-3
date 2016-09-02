From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zero Hydra Failures for 16.09
Date: Fri, 02 Sep 2016 09:53:19 +0000
Message-ID: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a call for testing of [release-16.09](https://github.com/NixOS/nixpkgs/tree/release-16.09) branch and fixing build failures.

Build failures of latest evaluation on http://hydra.nixos.org/jobset/nixos/release-16.09:

---
- [ ] [nixos.tests.grsecurity.i686-linux](http://hydra.nixos.org/build/40684687)
  - maintainers: @copumpkin, @joachifm
- [x] [nixos.tests.mathics.i686-linux](http://hydra.nixos.org/build/40674177)
  - maintainers: @benley
- [x] [nixos.tests.mathics.x86_64-linux](http://hydra.nixos.org/build/40669814)
  - maintainers: @benley
- [x] [nixos.tests.networking.networkd.macvlan.i686-linux](http://hydra.nixos.org/build/40687294)
  - maintainers: @wkennington
- [x] [nixos.tests.networking.networkd.macvlan.x86_64-linux](http://hydra.nixos.org/build/40690193)
  - maintainers: @wkennington
- [ ] [nixos.tests.pumpio.i686-linux](http://hydra.nixos.org/build/40683104)
  - maintainers: @rvl
- [ ] [nixos.tests.virtualbox.net-hostonlyif](http://hydra.nixos.org/build/40690563)
  - maintainers: @aszlig, @wkennington
- [ ] [nixpkgs.amdappsdkFull.i686-linux](http://hydra.nixos.org/build/40674388)
  - maintainers: @offlinehacker 
- [ ] [nixpkgs.amdappsdkFull.x86_64-linux](http://hydra.nixos.org/build/40693335)
  - maintainers: @offlinehacker 
- [ ] [nixpkgs.linuxPackages_chromiumos_3_14.ena.x86_64-linux](http://hydra.nixos.org/build/40678486)
  - maintainers: @edolstra 
- [ ] [nixpkgs.linuxPackages_chromiumos_3_14.virtualboxGuestAdditions.x86_64-linux](http://hydra.nixos.org/build/40674923)
  - maintainers: @sander
- [x] [nixpkgs.linuxPackages_chromiumos_3_18.lttng-modules.x86_64-linux](http://hydra.nixos.org/build/40669306)
  - maintainers: @bjornfor
- [x] [nixpkgs.linuxPackages_chromiumos_latest.lttng-modules.x86_64-linux](http://hydra.nixos.org/build/40692727)
  - maintainers: @bjornfor
- [ ] [nixpkgs.linuxPackages_grsec_nixos.virtualboxGuestAdditions.i686-linux](http://hydra.nixos.org/build/40685836)
  - maintainers: @sander
- [ ] [nixpkgs.linuxPackages_grsec_nixos.virtualboxGuestAdditions.x86_64-linux](http://hydra.nixos.org/build/40670574)
  - maintainers: @sander
- [x] [nixpkgs.mysqlWorkbench.x86_64-linux](http://hydra.nixos.org/build/40671281)
  - maintainers: Karn
- [x] [nixpkgs.x42-plugins.x86_64-linux](http://hydra.nixos.org/build/40671510)
  - maintainers: @magnetophon

cc @NixOS/nixpkgs-committers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18209
