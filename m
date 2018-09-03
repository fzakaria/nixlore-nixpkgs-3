From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] geant4 overhaul
Date: Mon, 03 Sep 2018 18:26:10 +0000
Message-ID: <40618.c418173569@nixpkgs.nixlore.dev>
In-Reply-To: <40618@nixpkgs.nixlore.dev>
References: <40618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40618#issuecomment-418173569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40618&attempt_id=240bedc2-ff52-4597-aecd-551f1529767a)

Attempted: g4py, geant4

Partial log (click to expand)
```
shrinking /nix/store/4pzvkzx7dk1xhpbf2nfrwb0srs07jxjs-g4py-10.4.1/lib/Geant4/G4run.so
shrinking /nix/store/4pzvkzx7dk1xhpbf2nfrwb0srs07jxjs-g4py-10.4.1/lib/Geant4/G4intercoms.so
shrinking /nix/store/4pzvkzx7dk1xhpbf2nfrwb0srs07jxjs-g4py-10.4.1/lib/Geant4/G4interface.so
shrinking /nix/store/4pzvkzx7dk1xhpbf2nfrwb0srs07jxjs-g4py-10.4.1/lib/Geant4/G4global.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4pzvkzx7dk1xhpbf2nfrwb0srs07jxjs-g4py-10.4.1/lib
patching script interpreter paths in /nix/store/4pzvkzx7dk1xhpbf2nfrwb0srs07jxjs-g4py-10.4.1
checking for references to /build in /nix/store/4pzvkzx7dk1xhpbf2nfrwb0srs07jxjs-g4py-10.4.1...
/nix/store/4pzvkzx7dk1xhpbf2nfrwb0srs07jxjs-g4py-10.4.1
/nix/store/spnwn9wpydfdsla1bmc821ihz6rppfd6-geant4-10.4.1
```
