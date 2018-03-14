From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itstool: 2.0.2 -> 2.0.4
Date: Wed, 14 Mar 2018 21:58:30 +0000
Message-ID: <37028.c373188800@nixpkgs.nixlore.dev>
In-Reply-To: <37028@nixpkgs.nixlore.dev>
References: <37028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37028#issuecomment-373188800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37028&attempt_id=2d6d8194-d3fb-4b16-8fff-0fccbb5a18f8)

Attempted: itstool

Partial log (click to expand)
```
make[2]: Leaving directory '/build/itstool-2.0.4'
make[1]: Leaving directory '/build/itstool-2.0.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wm11f7mp64a8rzjqi699506f979l6fa3-itstool-2.0.4
gzipping man pages under /nix/store/wm11f7mp64a8rzjqi699506f979l6fa3-itstool-2.0.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wm11f7mp64a8rzjqi699506f979l6fa3-itstool-2.0.4/bin
patching script interpreter paths in /nix/store/wm11f7mp64a8rzjqi699506f979l6fa3-itstool-2.0.4
checking for references to /build in /nix/store/wm11f7mp64a8rzjqi699506f979l6fa3-itstool-2.0.4...
/nix/store/wm11f7mp64a8rzjqi699506f979l6fa3-itstool-2.0.4
```
