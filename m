From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoflann: 1.2.3 -> 1.3.0
Date: Sun, 14 Oct 2018 10:37:49 +0000
Message-ID: <48384.c429615578@nixpkgs.nixlore.dev>
In-Reply-To: <48384@nixpkgs.nixlore.dev>
References: <48384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48384#issuecomment-429615578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48384&attempt_id=dc56f6ab-47a2-4551-abf1-8fb392388049)

Attempted: nanoflann

Partial log (click to expand)
```
-- Installing: /nix/store/lf3k3hbx35rjlcwnz4vcdpm4xv7lxi7l-nanoflann-1.3.0/lib/cmake/nanoflann/nanoflannConfig.cmake
-- Installing: /nix/store/lf3k3hbx35rjlcwnz4vcdpm4xv7lxi7l-nanoflann-1.3.0/lib/cmake/nanoflann/nanoflannConfigVersion.cmake
-- Installing: /nix/store/lf3k3hbx35rjlcwnz4vcdpm4xv7lxi7l-nanoflann-1.3.0/include/nanoflann.hpp
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lf3k3hbx35rjlcwnz4vcdpm4xv7lxi7l-nanoflann-1.3.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lf3k3hbx35rjlcwnz4vcdpm4xv7lxi7l-nanoflann-1.3.0/lib
patching script interpreter paths in /nix/store/lf3k3hbx35rjlcwnz4vcdpm4xv7lxi7l-nanoflann-1.3.0
checking for references to /build in /nix/store/lf3k3hbx35rjlcwnz4vcdpm4xv7lxi7l-nanoflann-1.3.0...
/nix/store/lf3k3hbx35rjlcwnz4vcdpm4xv7lxi7l-nanoflann-1.3.0
```
