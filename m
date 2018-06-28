From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphicsmagick: 1.3.29 -> 1.3.30
Date: Thu, 28 Jun 2018 04:45:43 +0000
Message-ID: <42704.c400909384@nixpkgs.nixlore.dev>
In-Reply-To: <42704@nixpkgs.nixlore.dev>
References: <42704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42704#issuecomment-400909384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42704&attempt_id=75580629-355e-4aa4-be34-a83756a148a5)

Attempted: graphicsmagick

Partial log (click to expand)
```
shrinking /nix/store/wadwnbaa59yfjmy6id16p3zpylhlgq6a-graphicsmagick-1.3.30/lib/libGraphicsMagick.so.3.18.1
gzipping man pages under /nix/store/wadwnbaa59yfjmy6id16p3zpylhlgq6a-graphicsmagick-1.3.30/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wadwnbaa59yfjmy6id16p3zpylhlgq6a-graphicsmagick-1.3.30/lib  /nix/store/wadwnbaa59yfjmy6id16p3zpylhlgq6a-graphicsmagick-1.3.30/bin
patching script interpreter paths in /nix/store/wadwnbaa59yfjmy6id16p3zpylhlgq6a-graphicsmagick-1.3.30
/nix/store/wadwnbaa59yfjmy6id16p3zpylhlgq6a-graphicsmagick-1.3.30/bin/GraphicsMagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/wadwnbaa59yfjmy6id16p3zpylhlgq6a-graphicsmagick-1.3.30/bin/GraphicsMagick-config: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/wadwnbaa59yfjmy6id16p3zpylhlgq6a-graphicsmagick-1.3.30/bin/GraphicsMagick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/wadwnbaa59yfjmy6id16p3zpylhlgq6a-graphicsmagick-1.3.30...
/nix/store/wadwnbaa59yfjmy6id16p3zpylhlgq6a-graphicsmagick-1.3.30
```
