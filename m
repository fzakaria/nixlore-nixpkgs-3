From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] trezord: 2.0.24 -> 2.0.25
Date: Fri, 30 Nov 2018 21:06:30 +0000
Message-ID: <51289.c443339483@nixpkgs.nixlore.dev>
In-Reply-To: <51289@nixpkgs.nixlore.dev>
References: <51289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51289#issuecomment-443339483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51289&attempt_id=8503a107-1b81-4599-b47d-29f85ee6ada8)

Attempted: trezord

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vw25zj3nzfd0r371cjazwfyvy8nsv6ri-trezord-go-2.0.25-bin
shrinking /nix/store/vw25zj3nzfd0r371cjazwfyvy8nsv6ri-trezord-go-2.0.25-bin/bin/trezord-go
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vw25zj3nzfd0r371cjazwfyvy8nsv6ri-trezord-go-2.0.25-bin/bin
patching script interpreter paths in /nix/store/vw25zj3nzfd0r371cjazwfyvy8nsv6ri-trezord-go-2.0.25-bin
checking for references to /build in /nix/store/vw25zj3nzfd0r371cjazwfyvy8nsv6ri-trezord-go-2.0.25-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/vw25zj3nzfd0r371cjazwfyvy8nsv6ri-trezord-go-2.0.25-bin
```
