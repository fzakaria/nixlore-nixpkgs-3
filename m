From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport 18.09] nextcloud module: init
Date: Thu, 04 Oct 2018 08:57:39 +0000
Message-ID: <47859.c426939668@nixpkgs.nixlore.dev>
In-Reply-To: <47859@nixpkgs.nixlore.dev>
References: <47859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47859#issuecomment-426939668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47859&attempt_id=1496b58a-9bb5-4c3a-b2d9-133a5c3caa92)

Attempted: nextcloud

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/li1gmn62kfarmbmch9vx5q248kgh4lzh-nextcloud-14.0.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/li1gmn62kfarmbmch9vx5q248kgh4lzh-nextcloud-14.0.1/lib
patching script interpreter paths in /nix/store/li1gmn62kfarmbmch9vx5q248kgh4lzh-nextcloud-14.0.1
checking for references to /build in /nix/store/li1gmn62kfarmbmch9vx5q248kgh4lzh-nextcloud-14.0.1...
/nix/store/li1gmn62kfarmbmch9vx5q248kgh4lzh-nextcloud-14.0.1
```
