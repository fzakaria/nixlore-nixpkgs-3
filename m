From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dante: 1.4.1 -> 1.4.2
Date: Mon, 26 Feb 2018 09:51:13 +0000
Message-ID: <35606.c368446124@nixpkgs.nixlore.dev>
In-Reply-To: <35606@nixpkgs.nixlore.dev>
References: <35606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35606#issuecomment-368446124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35606&attempt_id=7d90a868-fffd-410c-bab1-b4df5a9ba2af)

Partial log (click to expand)
```
shrinking /nix/store/3z75x46yp38ckpdvadhdk2mnvj1dz79s-dante-1.4.2/lib/libsocks.so.0.1.1
shrinking /nix/store/3z75x46yp38ckpdvadhdk2mnvj1dz79s-dante-1.4.2/lib/libdsocks.so
gzipping man pages under /nix/store/3z75x46yp38ckpdvadhdk2mnvj1dz79s-dante-1.4.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3z75x46yp38ckpdvadhdk2mnvj1dz79s-dante-1.4.2/lib  /nix/store/3z75x46yp38ckpdvadhdk2mnvj1dz79s-dante-1.4.2/bin  /nix/store/3z75x46yp38ckpdvadhdk2mnvj1dz79s-dante-1.4.2/sbin 
patching script interpreter paths in /nix/store/3z75x46yp38ckpdvadhdk2mnvj1dz79s-dante-1.4.2
/nix/store/3z75x46yp38ckpdvadhdk2mnvj1dz79s-dante-1.4.2/bin/socksify: interpreter directive changed from "/bin/sh -" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -"
checking for references to /tmp/nix-build-dante-1.4.2.drv-0 in /nix/store/3z75x46yp38ckpdvadhdk2mnvj1dz79s-dante-1.4.2...
moving /nix/store/3z75x46yp38ckpdvadhdk2mnvj1dz79s-dante-1.4.2/sbin/* to /nix/store/3z75x46yp38ckpdvadhdk2mnvj1dz79s-dante-1.4.2/bin
/nix/store/3z75x46yp38ckpdvadhdk2mnvj1dz79s-dante-1.4.2
```
