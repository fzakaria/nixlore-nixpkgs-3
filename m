From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: enable subtitles filter
Date: Sun, 25 Nov 2018 03:43:33 +0000
Message-ID: <50996.c441413059@nixpkgs.nixlore.dev>
In-Reply-To: <50996@nixpkgs.nixlore.dev>
References: <50996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50996#issuecomment-441413059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50996&attempt_id=b3b2d7c5-e7e5-49ff-a701-0443ffc429d5)

Attempted: ffmpeg

Partial log (click to expand)
```
gzipping man pages under /nix/store/5l2c7jf2b873xynv4dfc87wkgn9xwdmf-ffmpeg-3.4.4-man/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5l2c7jf2b873xynv4dfc87wkgn9xwdmf-ffmpeg-3.4.4-man
checking for references to /build in /nix/store/5l2c7jf2b873xynv4dfc87wkgn9xwdmf-ffmpeg-3.4.4-man...
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
Moving /nix/store/9baan39nn6ky17l922irhcgdx48ivq8s-ffmpeg-3.4.4/bin to /nix/store/1zkrlc58l2i6csvv30ilmakaw8fn50dw-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/9baan39nn6ky17l922irhcgdx48ivq8s-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/9baan39nn6ky17l922irhcgdx48ivq8s-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/cq3xa5agrm3h3362y7fq706dz3rk13if-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/9baan39nn6ky17l922irhcgdx48ivq8s-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
/nix/store/1zkrlc58l2i6csvv30ilmakaw8fn50dw-ffmpeg-3.4.4-bin
```
