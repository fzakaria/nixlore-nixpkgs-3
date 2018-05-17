From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.2.15 -> 1.2.16
Date: Thu, 17 May 2018 12:14:58 +0000
Message-ID: <40664.c389845733@nixpkgs.nixlore.dev>
In-Reply-To: <40664@nixpkgs.nixlore.dev>
References: <40664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40664#issuecomment-389845733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40664&attempt_id=2db8263d-7ae4-4134-9cc5-5dcee9e44671)

Attempted: librelp

Partial log (click to expand)
```
make[2]: Leaving directory '/build/librelp-1.2.16'
/nix/store/a6787dmhj4xpxwmqk8876gkyg00gr48h-librelp-1.2.16
make[1]: Leaving directory '/build/librelp-1.2.16'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a6787dmhj4xpxwmqk8876gkyg00gr48h-librelp-1.2.16
shrinking /nix/store/a6787dmhj4xpxwmqk8876gkyg00gr48h-librelp-1.2.16/lib/librelp.so.0.4.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a6787dmhj4xpxwmqk8876gkyg00gr48h-librelp-1.2.16/lib
patching script interpreter paths in /nix/store/a6787dmhj4xpxwmqk8876gkyg00gr48h-librelp-1.2.16
checking for references to /build in /nix/store/a6787dmhj4xpxwmqk8876gkyg00gr48h-librelp-1.2.16...
```
