From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] geant4 overhaul
Date: Thu, 16 Aug 2018 19:38:36 +0000
Message-ID: <40618.c413660977@nixpkgs.nixlore.dev>
In-Reply-To: <40618@nixpkgs.nixlore.dev>
References: <40618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40618#issuecomment-413660977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40618&attempt_id=b28f99f7-10b3-4e5b-a348-291bdf33897f)

Attempted: g4py, geant4

Partial log (click to expand)
```
shrinking /nix/store/8kplw6lsw1r27igm76pj1s7cp79wxg2b-g4py-10.4.1/lib/Geant4/G4track.so
shrinking /nix/store/8kplw6lsw1r27igm76pj1s7cp79wxg2b-g4py-10.4.1/lib/Geant4/G4processes.so
shrinking /nix/store/8kplw6lsw1r27igm76pj1s7cp79wxg2b-g4py-10.4.1/lib/Geant4/G4global.so
shrinking /nix/store/8kplw6lsw1r27igm76pj1s7cp79wxg2b-g4py-10.4.1/lib/Geant4/G4intercoms.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8kplw6lsw1r27igm76pj1s7cp79wxg2b-g4py-10.4.1/lib
patching script interpreter paths in /nix/store/8kplw6lsw1r27igm76pj1s7cp79wxg2b-g4py-10.4.1
checking for references to /build in /nix/store/8kplw6lsw1r27igm76pj1s7cp79wxg2b-g4py-10.4.1...
/nix/store/8kplw6lsw1r27igm76pj1s7cp79wxg2b-g4py-10.4.1
/nix/store/qmzrmp5iygl0m4df1rb5c5a6vckf953s-geant4-10.4.1
```
