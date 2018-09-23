From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xloadimage: init at 4.1
Date: Sun, 23 Sep 2018 07:29:37 +0000
Message-ID: <47198.c423797549@nixpkgs.nixlore.dev>
In-Reply-To: <47198@nixpkgs.nixlore.dev>
References: <47198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47198#issuecomment-423797549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47198&attempt_id=8e3d4722-7d93-48cf-acb4-a7f48520312f)

Attempted: xloadimage

Partial log (click to expand)
```
'/nix/store/6abvrkjzpbp57bsvsi97sn4ijfrh7yqz-xloadimage-4.1/share/man/man1/xsetbg.1x' -> '/nix/store/6abvrkjzpbp57bsvsi97sn4ijfrh7yqz-xloadimage-4.1/share/man/man1/xloadimage.1x'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6abvrkjzpbp57bsvsi97sn4ijfrh7yqz-xloadimage-4.1
shrinking /nix/store/6abvrkjzpbp57bsvsi97sn4ijfrh7yqz-xloadimage-4.1/bin/xloadimage
gzipping man pages under /nix/store/6abvrkjzpbp57bsvsi97sn4ijfrh7yqz-xloadimage-4.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6abvrkjzpbp57bsvsi97sn4ijfrh7yqz-xloadimage-4.1/bin
patching script interpreter paths in /nix/store/6abvrkjzpbp57bsvsi97sn4ijfrh7yqz-xloadimage-4.1
checking for references to /build in /nix/store/6abvrkjzpbp57bsvsi97sn4ijfrh7yqz-xloadimage-4.1...
/nix/store/6abvrkjzpbp57bsvsi97sn4ijfrh7yqz-xloadimage-4.1
```
