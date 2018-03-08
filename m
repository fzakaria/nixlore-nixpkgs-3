From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wyrd: fix build error with ncurses-6.0-abi5-compat
Date: Thu, 08 Mar 2018 18:45:16 +0000
Message-ID: <36544.c371583738@nixpkgs.nixlore.dev>
In-Reply-To: <36544@nixpkgs.nixlore.dev>
References: <36544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36544#issuecomment-371583738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36544&attempt_id=4c3375b2-4490-4945-81af-3761907ae54d)

Partial log (click to expand)
```
mv //nix/store/76b1pb7kqgz7ja5mb76dci8nxi3sqk1y-wyrd-1.4.6/bin/wyrd.opt //nix/store/76b1pb7kqgz7ja5mb76dci8nxi3sqk1y-wyrd-1.4.6/bin/wyrd
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/76b1pb7kqgz7ja5mb76dci8nxi3sqk1y-wyrd-1.4.6
shrinking /nix/store/76b1pb7kqgz7ja5mb76dci8nxi3sqk1y-wyrd-1.4.6/bin/wyrd
gzipping man pages under /nix/store/76b1pb7kqgz7ja5mb76dci8nxi3sqk1y-wyrd-1.4.6/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/76b1pb7kqgz7ja5mb76dci8nxi3sqk1y-wyrd-1.4.6/bin
patching script interpreter paths in /nix/store/76b1pb7kqgz7ja5mb76dci8nxi3sqk1y-wyrd-1.4.6
checking for references to /build in /nix/store/76b1pb7kqgz7ja5mb76dci8nxi3sqk1y-wyrd-1.4.6...
/nix/store/76b1pb7kqgz7ja5mb76dci8nxi3sqk1y-wyrd-1.4.6
```
