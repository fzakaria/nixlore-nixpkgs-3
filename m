From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libroxml: init at 2.3.0 and osm2xmap: init at 2.0 c1f7b68
Date: Sat, 03 Feb 2018 18:56:48 +0000
Message-ID: <30068.c362844850@nixpkgs.nixlore.dev>
In-Reply-To: <30068@nixpkgs.nixlore.dev>
References: <30068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30068#issuecomment-362844850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.30068&attempt_id=c88c68e2-62e3-4550-abab-541f9b3c54b5)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ykkn6dvnm1mz88air1alc7nn25jf3q7q-osm2xmap-2.0
shrinking /nix/store/ykkn6dvnm1mz88air1alc7nn25jf3q7q-osm2xmap-2.0/bin/osm2xmap
gzipping man pages under /nix/store/ykkn6dvnm1mz88air1alc7nn25jf3q7q-osm2xmap-2.0/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ykkn6dvnm1mz88air1alc7nn25jf3q7q-osm2xmap-2.0/bin
patching script interpreter paths in /nix/store/ykkn6dvnm1mz88air1alc7nn25jf3q7q-osm2xmap-2.0
checking for references to /build in /nix/store/ykkn6dvnm1mz88air1alc7nn25jf3q7q-osm2xmap-2.0...
/nix/store/ykkn6dvnm1mz88air1alc7nn25jf3q7q-osm2xmap-2.0
/nix/store/5j6yzrsa88rnj428rk0pd47vv5aa8pfl-libroxml-2.3.0
```
