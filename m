From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_2_8: 2.8.1 -> 2.8.2
Date: Sat, 27 Oct 2018 17:38:06 +0000
Message-ID: <49293.c433640409@nixpkgs.nixlore.dev>
In-Reply-To: <49293@nixpkgs.nixlore.dev>
References: <49293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49293#issuecomment-433640409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49293&attempt_id=2741aa76-f67f-4a51-a46a-2c71e5f6062b)

Attempted: libressl_2_8

Partial log (click to expand)
```
gzipping man pages under /nix/store/6x77840qb849754wld51xlphd24f8njq-libressl-2.8.2-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6x77840qb849754wld51xlphd24f8njq-libressl-2.8.2-man
checking for references to /build in /nix/store/6x77840qb849754wld51xlphd24f8njq-libressl-2.8.2-man...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
Moving /nix/store/dvlihynks8m9911aijcj136lc24f25j1-libressl-2.8.2-bin/bin/nc to /nix/store/spxzrvwc5zxk5xx3fwblr9h8dswvxzs4-libressl-2.8.2-nc/bin/nc
rmdir: failed to remove '/nix/store/dvlihynks8m9911aijcj136lc24f25j1-libressl-2.8.2-bin/bin': Directory not empty
Moving /nix/store/6x77840qb849754wld51xlphd24f8njq-libressl-2.8.2-man/share/man/man1/nc.1.gz to /nix/store/spxzrvwc5zxk5xx3fwblr9h8dswvxzs4-libressl-2.8.2-nc/share/man/man1/nc.1.gz
rmdir: failed to remove '/nix/store/6x77840qb849754wld51xlphd24f8njq-libressl-2.8.2-man/share/man/man1': Directory not empty
/nix/store/dvlihynks8m9911aijcj136lc24f25j1-libressl-2.8.2-bin
```
