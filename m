From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatari: 1.8.0 -> 2.1.0
Date: Tue, 27 Feb 2018 02:48:24 +0000
Message-ID: <35698.c368728571@nixpkgs.nixlore.dev>
In-Reply-To: <35698@nixpkgs.nixlore.dev>
References: <35698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35698#issuecomment-368728571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35698&attempt_id=b2b99ec2-5713-4450-9449-58ac8b6ecfb7)

Partial log (click to expand)
```
shrinking /nix/store/0m2izkbapsipqbjj2vkdi7yl4wlzsd5y-hatari-2.1.0/bin/hmsa
shrinking /nix/store/0m2izkbapsipqbjj2vkdi7yl4wlzsd5y-hatari-2.1.0/bin/hatari
gzipping man pages under /nix/store/0m2izkbapsipqbjj2vkdi7yl4wlzsd5y-hatari-2.1.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0m2izkbapsipqbjj2vkdi7yl4wlzsd5y-hatari-2.1.0/bin
patching script interpreter paths in /nix/store/0m2izkbapsipqbjj2vkdi7yl4wlzsd5y-hatari-2.1.0
/nix/store/0m2izkbapsipqbjj2vkdi7yl4wlzsd5y-hatari-2.1.0/bin/zip2st: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/0m2izkbapsipqbjj2vkdi7yl4wlzsd5y-hatari-2.1.0/bin/atari-hd-image: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/0m2izkbapsipqbjj2vkdi7yl4wlzsd5y-hatari-2.1.0...
/nix/store/0m2izkbapsipqbjj2vkdi7yl4wlzsd5y-hatari-2.1.0
```
