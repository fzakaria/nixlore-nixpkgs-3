From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] geant4 overhaul
Date: Thu, 17 May 2018 17:33:52 +0000
Message-ID: <40618.c389947535@nixpkgs.nixlore.dev>
In-Reply-To: <40618@nixpkgs.nixlore.dev>
References: <40618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40618#issuecomment-389947535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40618&attempt_id=336bb428-7836-431c-9fe7-c3c1708f653d)

Attempted: g4py, geant4

Partial log (click to expand)
```
shrinking /nix/store/pjnb8kydrz83g3hnq08kn32d9yjd7h6z-g4py-10.4.1/lib/Geant4/G4track.so
shrinking /nix/store/pjnb8kydrz83g3hnq08kn32d9yjd7h6z-g4py-10.4.1/lib/Geant4/G4processes.so
shrinking /nix/store/pjnb8kydrz83g3hnq08kn32d9yjd7h6z-g4py-10.4.1/lib/Geant4/G4global.so
shrinking /nix/store/pjnb8kydrz83g3hnq08kn32d9yjd7h6z-g4py-10.4.1/lib/Geant4/G4intercoms.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pjnb8kydrz83g3hnq08kn32d9yjd7h6z-g4py-10.4.1/lib
patching script interpreter paths in /nix/store/pjnb8kydrz83g3hnq08kn32d9yjd7h6z-g4py-10.4.1
checking for references to /build in /nix/store/pjnb8kydrz83g3hnq08kn32d9yjd7h6z-g4py-10.4.1...
/nix/store/pjnb8kydrz83g3hnq08kn32d9yjd7h6z-g4py-10.4.1
/nix/store/iq9h5far92hx5jwg0b49icrqhmg3596d-geant4-10.4.1
```
