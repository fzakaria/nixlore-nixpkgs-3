From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Thu, 17 May 2018 12:19:18 +0000
Message-ID: <40470.c389846782@nixpkgs.nixlore.dev>
In-Reply-To: <40470@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#issuecomment-389846782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40470&attempt_id=8c6bc574-2f95-4a67-b19d-ebc911bd21e6)

Attempted: libnl

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hvvj1rprkfl4qkkkwsw9gz8p9f48l025-libnl-3.4.0/lib
patching script interpreter paths in /nix/store/hvvj1rprkfl4qkkkwsw9gz8p9f48l025-libnl-3.4.0
checking for references to /build in /nix/store/hvvj1rprkfl4qkkkwsw9gz8p9f48l025-libnl-3.4.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/z5lyxx3x8z9pfamxqba3n4s8a7y1f147-libnl-3.4.0-man
gzipping man pages under /nix/store/z5lyxx3x8z9pfamxqba3n4s8a7y1f147-libnl-3.4.0-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/z5lyxx3x8z9pfamxqba3n4s8a7y1f147-libnl-3.4.0-man
checking for references to /build in /nix/store/z5lyxx3x8z9pfamxqba3n4s8a7y1f147-libnl-3.4.0-man...
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
```
