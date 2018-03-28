From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convmv: 2.04 -> 2.05
Date: Wed, 28 Mar 2018 15:18:41 +0000
Message-ID: <38005.c376925144@nixpkgs.nixlore.dev>
In-Reply-To: <38005@nixpkgs.nixlore.dev>
References: <38005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38005#issuecomment-376925144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38005&attempt_id=65ffd9d6-d901-47fb-af05-bdcfccdec1c2)

Attempted: convmv

Partial log (click to expand)
```
cp convmv.1.gz /nix/store/d9v8my0g1hxf1v2czxsvs7vx21b9cbzd-convmv-2.05/share/man/man1/
install -m 755 convmv /nix/store/d9v8my0g1hxf1v2czxsvs7vx21b9cbzd-convmv-2.05/bin/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d9v8my0g1hxf1v2czxsvs7vx21b9cbzd-convmv-2.05
gzipping man pages under /nix/store/d9v8my0g1hxf1v2czxsvs7vx21b9cbzd-convmv-2.05/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d9v8my0g1hxf1v2czxsvs7vx21b9cbzd-convmv-2.05/bin
patching script interpreter paths in /nix/store/d9v8my0g1hxf1v2czxsvs7vx21b9cbzd-convmv-2.05
checking for references to /build in /nix/store/d9v8my0g1hxf1v2czxsvs7vx21b9cbzd-convmv-2.05...
/nix/store/d9v8my0g1hxf1v2czxsvs7vx21b9cbzd-convmv-2.05
```
