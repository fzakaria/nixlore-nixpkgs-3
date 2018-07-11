From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire-bin: 6.6.7 -> 6.7.0
Date: Wed, 11 Jul 2018 12:25:00 +0000
Message-ID: <43344.c404150404@nixpkgs.nixlore.dev>
In-Reply-To: <43344@nixpkgs.nixlore.dev>
References: <43344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43344#issuecomment-404150404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43344&attempt_id=8165783a-bc22-409a-8100-1604ca37ac72)

Attempted: frostwire-bin

Partial log (click to expand)
```
shrinking /nix/store/mscwqqxmscaqhxk3rlixkhviaj5nir3h-frostwire-6.7.0/share/java/libSystemUtilities.so
shrinking /nix/store/mscwqqxmscaqhxk3rlixkhviaj5nir3h-frostwire-6.7.0/share/java/libSystemUtilitiesX86.so
shrinking /nix/store/mscwqqxmscaqhxk3rlixkhviaj5nir3h-frostwire-6.7.0/share/java/libjlibtorrent.so
shrinking /nix/store/mscwqqxmscaqhxk3rlixkhviaj5nir3h-frostwire-6.7.0/share/java/libjlibtorrentX86.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mscwqqxmscaqhxk3rlixkhviaj5nir3h-frostwire-6.7.0/bin
patching script interpreter paths in /nix/store/mscwqqxmscaqhxk3rlixkhviaj5nir3h-frostwire-6.7.0
/nix/store/mscwqqxmscaqhxk3rlixkhviaj5nir3h-frostwire-6.7.0/share/java/frostwire: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/mscwqqxmscaqhxk3rlixkhviaj5nir3h-frostwire-6.7.0...
/nix/store/mscwqqxmscaqhxk3rlixkhviaj5nir3h-frostwire-6.7.0
```
