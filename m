From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] geant4 overhaul
Date: Wed, 16 May 2018 22:55:58 +0000
Message-ID: <40618.c389691554@nixpkgs.nixlore.dev>
In-Reply-To: <40618@nixpkgs.nixlore.dev>
References: <40618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40618#issuecomment-389691554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40618&attempt_id=775c9d35-a69b-4dfe-8a01-2d1a9576db82)

Attempted: g4py, geant4

Partial log (click to expand)
```
shrinking /nix/store/wgn58bb3g8z837s1za12q91qiay0s1a2-g4py-10.4.1/lib/Geant4/G4track.so
shrinking /nix/store/wgn58bb3g8z837s1za12q91qiay0s1a2-g4py-10.4.1/lib/Geant4/G4processes.so
shrinking /nix/store/wgn58bb3g8z837s1za12q91qiay0s1a2-g4py-10.4.1/lib/Geant4/G4global.so
shrinking /nix/store/wgn58bb3g8z837s1za12q91qiay0s1a2-g4py-10.4.1/lib/Geant4/G4intercoms.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wgn58bb3g8z837s1za12q91qiay0s1a2-g4py-10.4.1/lib
patching script interpreter paths in /nix/store/wgn58bb3g8z837s1za12q91qiay0s1a2-g4py-10.4.1
checking for references to /build in /nix/store/wgn58bb3g8z837s1za12q91qiay0s1a2-g4py-10.4.1...
/nix/store/wgn58bb3g8z837s1za12q91qiay0s1a2-g4py-10.4.1
/nix/store/v7ky541kkmnf9xnd8i0wa92xf13cygaa-geant4-10.4.1
```
