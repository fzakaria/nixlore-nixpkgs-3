From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmmp: 1.2.1 -> 1.2.2
Date: Wed, 06 Jun 2018 05:11:59 +0000
Message-ID: <41525.c394942177@nixpkgs.nixlore.dev>
In-Reply-To: <41525@nixpkgs.nixlore.dev>
References: <41525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41525#issuecomment-394942177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41525&attempt_id=6351ea1d-222f-4d39-a2b9-8a0dcf586653)

Attempted: qmmp

Partial log (click to expand)
```
shrinking /nix/store/if71fd1rj9vb1b9m7qpfr0p47ch1bd2x-qmmp-1.2.2/lib/qmmp/Input/libflac.so
shrinking /nix/store/if71fd1rj9vb1b9m7qpfr0p47ch1bd2x-qmmp-1.2.2/lib/qmmp/Input/libmad.so
shrinking /nix/store/if71fd1rj9vb1b9m7qpfr0p47ch1bd2x-qmmp-1.2.2/lib/libqmmpui.so.1.2.2
shrinking /nix/store/if71fd1rj9vb1b9m7qpfr0p47ch1bd2x-qmmp-1.2.2/lib/libqmmp.so.1.2.2
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/if71fd1rj9vb1b9m7qpfr0p47ch1bd2x-qmmp-1.2.2/lib  /nix/store/if71fd1rj9vb1b9m7qpfr0p47ch1bd2x-qmmp-1.2.2/bin
patching script interpreter paths in /nix/store/if71fd1rj9vb1b9m7qpfr0p47ch1bd2x-qmmp-1.2.2
checking for references to /build in /nix/store/if71fd1rj9vb1b9m7qpfr0p47ch1bd2x-qmmp-1.2.2...
postPatchMkspecs
/nix/store/if71fd1rj9vb1b9m7qpfr0p47ch1bd2x-qmmp-1.2.2
```
