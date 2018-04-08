From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaLib: 1.1.5 -> 1.1.6
Date: Sun, 08 Apr 2018 06:23:53 +0000
Message-ID: <38591.c379524282@nixpkgs.nixlore.dev>
In-Reply-To: <38591@nixpkgs.nixlore.dev>
References: <38591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38591#issuecomment-379524282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38591&attempt_id=b329d82e-2009-431d-b69e-2eb7a1a1da4e)

Attempted: alsaLib

Partial log (click to expand)
```
shrinking /nix/store/1mcgmbq54mba1r8mq54mlzm833pb0572-alsa-lib-1.1.6/bin/aserver
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1mcgmbq54mba1r8mq54mlzm833pb0572-alsa-lib-1.1.6/lib  /nix/store/1mcgmbq54mba1r8mq54mlzm833pb0572-alsa-lib-1.1.6/bin
patching script interpreter paths in /nix/store/1mcgmbq54mba1r8mq54mlzm833pb0572-alsa-lib-1.1.6
checking for references to /build in /nix/store/1mcgmbq54mba1r8mq54mlzm833pb0572-alsa-lib-1.1.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/vcp8lq2jb69q8aq055mbyfz5s12y3r8r-alsa-lib-1.1.6-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vcp8lq2jb69q8aq055mbyfz5s12y3r8r-alsa-lib-1.1.6-dev/lib
patching script interpreter paths in /nix/store/vcp8lq2jb69q8aq055mbyfz5s12y3r8r-alsa-lib-1.1.6-dev
checking for references to /build in /nix/store/vcp8lq2jb69q8aq055mbyfz5s12y3r8r-alsa-lib-1.1.6-dev...
```
