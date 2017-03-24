From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Merge LLVM 4.0 Darwin stdenv
Date: Fri, 24 Mar 2017 16:01:07 +0000
Message-ID: <24294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24294
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is to help me and @LnL7 (and anyone else who wants to help) track which packages the LLVM 4 upgrade breaks. I'm harvesting it from [here](http://hydra.nixos.org/eval/1344071?compare=trunk#tabs-now-fail).

- [ ] [atlasWithLapack.x86_64-darwin](http://hydra.nixos.org/build/50771271)
- [ ] [atomicparsley.x86_64-darwin](http://hydra.nixos.org/build/50777742)
- [ ] [bedtools.x86_64-darwin](http://hydra.nixos.org/build/50776777)
- [x] [buildbot.x86_64-darwin](http://hydra.nixos.org/build/50775147)
- [x] [caf.x86_64-darwin](http://hydra.nixos.org/build/50772243)
- [x] [capnproto.x86_64-darwin](http://hydra.nixos.org/build/50770122)
- [ ] [flann.x86_64-darwin](http://hydra.nixos.org/build/50777805)
- [ ] [grib-api.x86_64-darwin](http://hydra.nixos.org/build/50776566)
- [ ] [haskellPackages.foldl-statistics.x86_64-darwin](http://hydra.nixos.org/build/50776441)
- [ ] [haskellPackages.pipes-concurrency.x86_64-darwin](http://hydra.nixos.org/build/50770477)
- [x] [iperf2.x86_64-darwin](http://hydra.nixos.org/build/50773927)
- [ ] [lean2.x86_64-darwin](http://hydra.nixos.org/build/50777700)
- [x] [nix.x86_64-darwin](http://hydra.nixos.org/build/50772793)
- [x] [nixStable.x86_64-darwin](http://hydra.nixos.org/build/50776967)
- [x] [nodejs-4_x.x86_64-darwin](http://hydra.nixos.org/build/50772514)
- [x] [nodejs-slim-4_x.x86_64-darwin](http://hydra.nixos.org/build/50777243)
- [x] [podofo.x86_64-darwin](http://hydra.nixos.org/build/50772525)
- [x] [qt4.x86_64-darwin](http://hydra.nixos.org/build/50770432)
- [x] [qt48.x86_64-darwin](http://hydra.nixos.org/build/50775490)
- [x] [qt48Full.x86_64-darwin](http://hydra.nixos.org/build/50772538)
- [x] [qt56.qtbase.x86_64-darwin](http://hydra.nixos.org/build/50770905)
- [x] [qt57.qtbase.x86_64-darwin](http://hydra.nixos.org/build/50776921)
- [ ] [root.x86_64-darwin](http://hydra.nixos.org/build/50774882)
- [x] [rtags.x86_64-darwin](http://hydra.nixos.org/build/50777321)
- [x] [rustc.x86_64-darwin](http://hydra.nixos.org/build/50775846)
- [ ] [swftools.x86_64-darwin](http://hydra.nixos.org/build/50772296)
- [ ] [vtk.x86_64-darwin](http://hydra.nixos.org/build/50777940)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24294
