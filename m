From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: enable libdrm
Date: Tue, 30 Oct 2018 08:05:09 +0000
Message-ID: <49389.c434206838@nixpkgs.nixlore.dev>
In-Reply-To: <49389@nixpkgs.nixlore.dev>
References: <49389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49389#issuecomment-434206838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49389&attempt_id=9eafd238-7ba1-4610-99f3-706e9d5f07a3)

Attempted: ffmpeg

Partial log (click to expand)
```
gzipping man pages under /nix/store/mq52niz2g6898hypyx2j35aa680ljqhs-ffmpeg-3.4.4-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mq52niz2g6898hypyx2j35aa680ljqhs-ffmpeg-3.4.4-man
checking for references to /build in /nix/store/mq52niz2g6898hypyx2j35aa680ljqhs-ffmpeg-3.4.4-man...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
Moving /nix/store/2nrk0b4bckdqji058vq1m20s0awh54dx-ffmpeg-3.4.4/bin to /nix/store/ab63pql5d9fjv249mcdpk0g36rgxx8s4-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/2nrk0b4bckdqji058vq1m20s0awh54dx-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/2nrk0b4bckdqji058vq1m20s0awh54dx-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/mqdvs5chrsw8gh1iwv82q1ypfjmaij9v-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/2nrk0b4bckdqji058vq1m20s0awh54dx-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
/nix/store/ab63pql5d9fjv249mcdpk0g36rgxx8s4-ffmpeg-3.4.4-bin
```
