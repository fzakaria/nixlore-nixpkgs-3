From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivemount: 0.8.3 -> 0.8.7
Date: Tue, 06 Feb 2018 15:13:02 +0000
Message-ID: <34667.c363452397@nixpkgs.nixlore.dev>
In-Reply-To: <34667@nixpkgs.nixlore.dev>
References: <34667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34667#issuecomment-363452397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34667&attempt_id=4b84915b-248c-470b-9f24-49ec4e25bfa4)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/archivemount-0.8.7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4ainpharjklz8rzys3v4hycwcf3qgp4f-archivemount-0.8.7
shrinking /nix/store/4ainpharjklz8rzys3v4hycwcf3qgp4f-archivemount-0.8.7/bin/archivemount
gzipping man pages under /nix/store/4ainpharjklz8rzys3v4hycwcf3qgp4f-archivemount-0.8.7/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ainpharjklz8rzys3v4hycwcf3qgp4f-archivemount-0.8.7/bin
patching script interpreter paths in /nix/store/4ainpharjklz8rzys3v4hycwcf3qgp4f-archivemount-0.8.7
checking for references to /build in /nix/store/4ainpharjklz8rzys3v4hycwcf3qgp4f-archivemount-0.8.7...
/nix/store/4ainpharjklz8rzys3v4hycwcf3qgp4f-archivemount-0.8.7
```
