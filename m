From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] geant4 overhaul
Date: Fri, 07 Sep 2018 16:38:44 +0000
Message-ID: <46019.c419496802@nixpkgs.nixlore.dev>
In-Reply-To: <46019@nixpkgs.nixlore.dev>
References: <46019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46019#issuecomment-419496802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46019&attempt_id=bea84384-fd38-411a-85bd-25e85c9c802b)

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
