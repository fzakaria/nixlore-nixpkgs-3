From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexcurse: fix build with gcc7
Date: Fri, 09 Mar 2018 16:32:47 +0000
Message-ID: <36663.c371864602@nixpkgs.nixlore.dev>
In-Reply-To: <36663@nixpkgs.nixlore.dev>
References: <36663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36663#issuecomment-371864602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36663&attempt_id=8abe548b-29cd-460b-91fd-060d6fe87e22)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yxlyq860gq8qyavja52n1hkx1dg0dis2-hexcurse-1.60.0
shrinking /nix/store/yxlyq860gq8qyavja52n1hkx1dg0dis2-hexcurse-1.60.0/bin/hexcurse
gzipping man pages under /nix/store/yxlyq860gq8qyavja52n1hkx1dg0dis2-hexcurse-1.60.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yxlyq860gq8qyavja52n1hkx1dg0dis2-hexcurse-1.60.0/bin
patching script interpreter paths in /nix/store/yxlyq860gq8qyavja52n1hkx1dg0dis2-hexcurse-1.60.0
checking for references to /build in /nix/store/yxlyq860gq8qyavja52n1hkx1dg0dis2-hexcurse-1.60.0...
/nix/store/yxlyq860gq8qyavja52n1hkx1dg0dis2-hexcurse-1.60.0
```
