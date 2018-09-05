From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add support for libssh and speex
Date: Wed, 05 Sep 2018 15:13:22 +0000
Message-ID: <46078.c418768171@nixpkgs.nixlore.dev>
In-Reply-To: <46078@nixpkgs.nixlore.dev>
References: <46078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46078#issuecomment-418768171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46078&attempt_id=4946dbfd-b264-4644-ba0a-c322779b0d0a)

Attempted: ffmpeg

Partial log (click to expand)
```
gzipping man pages under /nix/store/08fpq3b1d5qbcml8cbjinyhw8jq50g4v-ffmpeg-3.4.4-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/08fpq3b1d5qbcml8cbjinyhw8jq50g4v-ffmpeg-3.4.4-man
checking for references to /build in /nix/store/08fpq3b1d5qbcml8cbjinyhw8jq50g4v-ffmpeg-3.4.4-man...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
Moving /nix/store/y1ada7r1g6xv35y1k5485il4qlfvjn6j-ffmpeg-3.4.4/bin to /nix/store/0i5nlz58q5gkm0hl99ybx2w9dwcvgn57-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/y1ada7r1g6xv35y1k5485il4qlfvjn6j-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/y1ada7r1g6xv35y1k5485il4qlfvjn6j-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/15aah9cm9lb763r7j3qymbfdrb6kh4ms-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/y1ada7r1g6xv35y1k5485il4qlfvjn6j-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
/nix/store/0i5nlz58q5gkm0hl99ybx2w9dwcvgn57-ffmpeg-3.4.4-bin
```
