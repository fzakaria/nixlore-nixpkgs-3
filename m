From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodplug: 0.8.8.5 -> 0.8.9.0
Date: Tue, 27 Feb 2018 06:06:18 +0000
Message-ID: <35790.c368758147@nixpkgs.nixlore.dev>
In-Reply-To: <35790@nixpkgs.nixlore.dev>
References: <35790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35790#issuecomment-368758147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35790&attempt_id=e8dc7dd6-1008-4f9a-89f4-48448af2abf5)

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-libmodplug-0.8.9.0.drv-0/libmodplug-0.8.9.0'
make[1]: Leaving directory '/tmp/nix-build-libmodplug-0.8.9.0.drv-0/libmodplug-0.8.9.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vbfn9xivgfy294g5216r6jcy78dg9rf3-libmodplug-0.8.9.0
shrinking /nix/store/vbfn9xivgfy294g5216r6jcy78dg9rf3-libmodplug-0.8.9.0/lib/libmodplug.so.1.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vbfn9xivgfy294g5216r6jcy78dg9rf3-libmodplug-0.8.9.0/lib 
patching script interpreter paths in /nix/store/vbfn9xivgfy294g5216r6jcy78dg9rf3-libmodplug-0.8.9.0
checking for references to /tmp/nix-build-libmodplug-0.8.9.0.drv-0 in /nix/store/vbfn9xivgfy294g5216r6jcy78dg9rf3-libmodplug-0.8.9.0...
/nix/store/vbfn9xivgfy294g5216r6jcy78dg9rf3-libmodplug-0.8.9.0
```
