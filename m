From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratpoints: 2.1.3 -> 2.1.3.p4; add darwin support
Date: Wed, 15 Aug 2018 06:28:16 +0000
Message-ID: <45009.c413106096@nixpkgs.nixlore.dev>
In-Reply-To: <45009@nixpkgs.nixlore.dev>
References: <45009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45009#issuecomment-413106096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45009&attempt_id=52c75739-f600-4a52-bb6a-9a7b55bbccf3)

Attempted: ratpoints

Partial log (click to expand)
```
chmod 755 /nix/store/vxl2l8hcfdvh8xxpid08j1wjag0r6wl8-ratpoints-2.1.3.p4/bin/ratpoints
cp ratpoints.h /nix/store/vxl2l8hcfdvh8xxpid08j1wjag0r6wl8-ratpoints-2.1.3.p4/include/
chmod 644 /nix/store/vxl2l8hcfdvh8xxpid08j1wjag0r6wl8-ratpoints-2.1.3.p4/include/ratpoints.h
cp libratpoints.a /nix/store/vxl2l8hcfdvh8xxpid08j1wjag0r6wl8-ratpoints-2.1.3.p4/lib/
chmod 644 /nix/store/vxl2l8hcfdvh8xxpid08j1wjag0r6wl8-ratpoints-2.1.3.p4/lib/libratpoints.a
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vxl2l8hcfdvh8xxpid08j1wjag0r6wl8-ratpoints-2.1.3.p4/lib  /nix/store/vxl2l8hcfdvh8xxpid08j1wjag0r6wl8-ratpoints-2.1.3.p4/bin
patching script interpreter paths in /nix/store/vxl2l8hcfdvh8xxpid08j1wjag0r6wl8-ratpoints-2.1.3.p4
/nix/store/vxl2l8hcfdvh8xxpid08j1wjag0r6wl8-ratpoints-2.1.3.p4
```
