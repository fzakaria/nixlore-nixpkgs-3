From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silver-searcher: 2.1.0 -> 2.2.0
Date: Tue, 07 Aug 2018 13:33:22 +0000
Message-ID: <44613.c411057360@nixpkgs.nixlore.dev>
In-Reply-To: <44613@nixpkgs.nixlore.dev>
References: <44613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44613#issuecomment-411057360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44613&attempt_id=8108b1e4-7085-4b65-9334-1176014bdaf4)

Attempted: silver-searcher

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/62bgqnzcn9hzli16smr40drinixah8i6-silver-searcher-2.2.0
shrinking /nix/store/62bgqnzcn9hzli16smr40drinixah8i6-silver-searcher-2.2.0/bin/ag
gzipping man pages under /nix/store/62bgqnzcn9hzli16smr40drinixah8i6-silver-searcher-2.2.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/62bgqnzcn9hzli16smr40drinixah8i6-silver-searcher-2.2.0/bin
patching script interpreter paths in /nix/store/62bgqnzcn9hzli16smr40drinixah8i6-silver-searcher-2.2.0
checking for references to /build in /nix/store/62bgqnzcn9hzli16smr40drinixah8i6-silver-searcher-2.2.0...
/nix/store/62bgqnzcn9hzli16smr40drinixah8i6-silver-searcher-2.2.0
```
