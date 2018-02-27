From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialindex: 1.8.1 -> 1.8.5
Date: Tue, 27 Feb 2018 06:05:56 +0000
Message-ID: <35806.c368758093@nixpkgs.nixlore.dev>
In-Reply-To: <35806@nixpkgs.nixlore.dev>
References: <35806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35806#issuecomment-368758093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35806&attempt_id=3a42a11a-355e-412a-a30d-f84c0e2654ee)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-libspatialindex-1.8.5.drv-0/spatialindex-src-1.8.5/include'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/37qfplsqfz7lq058pg2cvvm592yzvvf9-libspatialindex-1.8.5
shrinking /nix/store/37qfplsqfz7lq058pg2cvvm592yzvvf9-libspatialindex-1.8.5/lib/libspatialindex.so.4.0.1
shrinking /nix/store/37qfplsqfz7lq058pg2cvvm592yzvvf9-libspatialindex-1.8.5/lib/libspatialindex_c.so.4.0.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/37qfplsqfz7lq058pg2cvvm592yzvvf9-libspatialindex-1.8.5/lib 
patching script interpreter paths in /nix/store/37qfplsqfz7lq058pg2cvvm592yzvvf9-libspatialindex-1.8.5
checking for references to /tmp/nix-build-libspatialindex-1.8.5.drv-0 in /nix/store/37qfplsqfz7lq058pg2cvvm592yzvvf9-libspatialindex-1.8.5...
/nix/store/37qfplsqfz7lq058pg2cvvm592yzvvf9-libspatialindex-1.8.5
```
