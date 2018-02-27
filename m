From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.6.1 -> 3.6.2
Date: Tue, 27 Feb 2018 04:13:04 +0000
Message-ID: <35706.c368741594@nixpkgs.nixlore.dev>
In-Reply-To: <35706@nixpkgs.nixlore.dev>
References: <35706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35706#issuecomment-368741594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35706&attempt_id=184e5097-e85c-4927-908c-0730e57e5126)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/geos-3.6.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f1m1njmd358i9cyj7qdzh76alx5k8gvf-geos-3.6.2
shrinking /nix/store/f1m1njmd358i9cyj7qdzh76alx5k8gvf-geos-3.6.2/lib/libgeos_c.so.1.10.2
shrinking /nix/store/f1m1njmd358i9cyj7qdzh76alx5k8gvf-geos-3.6.2/lib/libgeos-3.6.2.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f1m1njmd358i9cyj7qdzh76alx5k8gvf-geos-3.6.2/lib  /nix/store/f1m1njmd358i9cyj7qdzh76alx5k8gvf-geos-3.6.2/bin
patching script interpreter paths in /nix/store/f1m1njmd358i9cyj7qdzh76alx5k8gvf-geos-3.6.2
/nix/store/f1m1njmd358i9cyj7qdzh76alx5k8gvf-geos-3.6.2/bin/geos-config: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/f1m1njmd358i9cyj7qdzh76alx5k8gvf-geos-3.6.2...
```
