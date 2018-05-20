From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 6.0.38 -> 6.0.40
Date: Sun, 20 May 2018 21:37:43 +0000
Message-ID: <40836.c390514850@nixpkgs.nixlore.dev>
In-Reply-To: <40836@nixpkgs.nixlore.dev>
References: <40836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40836#issuecomment-390514850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40836&attempt_id=53c959f4-0db4-47e5-b5bc-14801d6221e9)

Attempted: praat

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/51k239kq3pb732lar9y4j996p8inmmzq-praat-6.0.40
shrinking /nix/store/51k239kq3pb732lar9y4j996p8inmmzq-praat-6.0.40/bin/praat
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/51k239kq3pb732lar9y4j996p8inmmzq-praat-6.0.40/bin
patching script interpreter paths in /nix/store/51k239kq3pb732lar9y4j996p8inmmzq-praat-6.0.40
checking for references to /build in /nix/store/51k239kq3pb732lar9y4j996p8inmmzq-praat-6.0.40...
/nix/store/51k239kq3pb732lar9y4j996p8inmmzq-praat-6.0.40
```
