From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jshon: 20140712 -> 20160111.2
Date: Fri, 09 Mar 2018 04:46:11 +0000
Message-ID: <36602.c371712240@nixpkgs.nixlore.dev>
In-Reply-To: <36602@nixpkgs.nixlore.dev>
References: <36602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36602#issuecomment-371712240
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36602&attempt_id=9698bff8-3e91-4fe7-920e-e0768a8d60f3)

Partial log (click to expand)
```
install -D jshon.1 /nix/store/43plgxrazwx4nns2da0n2mx2zv9lcnh6-jshon-20160111.2/share/man/man1//jshon.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/43plgxrazwx4nns2da0n2mx2zv9lcnh6-jshon-20160111.2
shrinking /nix/store/43plgxrazwx4nns2da0n2mx2zv9lcnh6-jshon-20160111.2/bin/jshon
gzipping man pages under /nix/store/43plgxrazwx4nns2da0n2mx2zv9lcnh6-jshon-20160111.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/43plgxrazwx4nns2da0n2mx2zv9lcnh6-jshon-20160111.2/bin
patching script interpreter paths in /nix/store/43plgxrazwx4nns2da0n2mx2zv9lcnh6-jshon-20160111.2
checking for references to /build in /nix/store/43plgxrazwx4nns2da0n2mx2zv9lcnh6-jshon-20160111.2...
/nix/store/43plgxrazwx4nns2da0n2mx2zv9lcnh6-jshon-20160111.2
```
