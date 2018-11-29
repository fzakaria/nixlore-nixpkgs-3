From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: fix cross compilation
Date: Thu, 29 Nov 2018 11:17:48 +0000
Message-ID: <51170.c442797715@nixpkgs.nixlore.dev>
In-Reply-To: <51170@nixpkgs.nixlore.dev>
References: <51170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51170#issuecomment-442797715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51170&attempt_id=f07340bd-743f-408b-bb71-a5473fa4a2a9)

Attempted: pkgsCross.aarch64-multiplatform.xfsprogs, xfsprogs

Partial log (click to expand)
```
strip is /nix/store/kjh00kmvpdvy82y17rxgj41c908my324-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/56wv4d0rk90g0zyfk9xk41hk9aif4bnl-xfsprogs-4.14.0/lib
patching script interpreter paths in /nix/store/56wv4d0rk90g0zyfk9xk41hk9aif4bnl-xfsprogs-4.14.0
checking for references to /build/ in /nix/store/56wv4d0rk90g0zyfk9xk41hk9aif4bnl-xfsprogs-4.14.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/zz6753yw0n7smwl2pn2bqqrb2k87v5f9-xfsprogs-4.14.0-doc
strip is /nix/store/kjh00kmvpdvy82y17rxgj41c908my324-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zz6753yw0n7smwl2pn2bqqrb2k87v5f9-xfsprogs-4.14.0-doc
checking for references to /build/ in /nix/store/zz6753yw0n7smwl2pn2bqqrb2k87v5f9-xfsprogs-4.14.0-doc...
/nix/store/jb8q3v4jg652rab4sv0gr6061cbwrdgv-xfsprogs-4.14.0-bin
/nix/store/637r1vizwxrm66s9sjsi25fdlzq8jfpy-xfsprogs-4.14.0-bin
```
