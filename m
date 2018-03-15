From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libu2f-host: 1.1.4 -> 1.1.5
Date: Thu, 15 Mar 2018 01:59:05 +0000
Message-ID: <37052.c373234943@nixpkgs.nixlore.dev>
In-Reply-To: <37052@nixpkgs.nixlore.dev>
References: <37052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37052#issuecomment-373234943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37052&attempt_id=671decb1-9ab1-4121-bdcb-58e00ab84246)

Attempted: libu2f-host

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/i9j665zr4lmrjarh8y86hbr6ban3bfdv-libu2f-host-1.1.5/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/i9j665zr4lmrjarh8y86hbr6ban3bfdv-libu2f-host-1.1.5
shrinking /nix/store/i9j665zr4lmrjarh8y86hbr6ban3bfdv-libu2f-host-1.1.5/bin/u2f-host
shrinking /nix/store/i9j665zr4lmrjarh8y86hbr6ban3bfdv-libu2f-host-1.1.5/lib/libu2f-host.so.0.1.5
gzipping man pages under /nix/store/i9j665zr4lmrjarh8y86hbr6ban3bfdv-libu2f-host-1.1.5/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i9j665zr4lmrjarh8y86hbr6ban3bfdv-libu2f-host-1.1.5/lib  /nix/store/i9j665zr4lmrjarh8y86hbr6ban3bfdv-libu2f-host-1.1.5/bin
patching script interpreter paths in /nix/store/i9j665zr4lmrjarh8y86hbr6ban3bfdv-libu2f-host-1.1.5
checking for references to /build in /nix/store/i9j665zr4lmrjarh8y86hbr6ban3bfdv-libu2f-host-1.1.5...
/nix/store/i9j665zr4lmrjarh8y86hbr6ban3bfdv-libu2f-host-1.1.5
```
