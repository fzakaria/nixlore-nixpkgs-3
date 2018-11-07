From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] backport trezord: 2.0.19 -> 2.0.24
Date: Wed, 07 Nov 2018 16:42:49 +0000
Message-ID: <49832.c436691174@nixpkgs.nixlore.dev>
In-Reply-To: <49832@nixpkgs.nixlore.dev>
References: <49832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49832#issuecomment-436691174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49832&attempt_id=43effc53-5d0e-4e43-a00d-079d515e4aaa)

Attempted: trezord

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vkc9k3d2nl11lja0phy7bz0csr7xav4g-trezord-go-2.0.24-bin
shrinking /nix/store/vkc9k3d2nl11lja0phy7bz0csr7xav4g-trezord-go-2.0.24-bin/bin/trezord-go
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vkc9k3d2nl11lja0phy7bz0csr7xav4g-trezord-go-2.0.24-bin/bin
patching script interpreter paths in /nix/store/vkc9k3d2nl11lja0phy7bz0csr7xav4g-trezord-go-2.0.24-bin
checking for references to /build in /nix/store/vkc9k3d2nl11lja0phy7bz0csr7xav4g-trezord-go-2.0.24-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/vkc9k3d2nl11lja0phy7bz0csr7xav4g-trezord-go-2.0.24-bin
```
