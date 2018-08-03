From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afflib: use python3
Date: Fri, 03 Aug 2018 16:14:07 +0000
Message-ID: <44410.c410302551@nixpkgs.nixlore.dev>
In-Reply-To: <44410@nixpkgs.nixlore.dev>
References: <44410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44410#issuecomment-410302551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44410&attempt_id=3c526f28-fbed-4100-af08-329163867bed)

Attempted: sleuthkit

Partial log (click to expand)
```
shrinking /nix/store/wz22gaqz38sxab64smvl2qjnk7vi3nph-sleuthkit-4.6.1/lib/libtsk.so.13.4.2
gzipping man pages under /nix/store/wz22gaqz38sxab64smvl2qjnk7vi3nph-sleuthkit-4.6.1/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wz22gaqz38sxab64smvl2qjnk7vi3nph-sleuthkit-4.6.1/lib  /nix/store/wz22gaqz38sxab64smvl2qjnk7vi3nph-sleuthkit-4.6.1/bin
patching script interpreter paths in /nix/store/wz22gaqz38sxab64smvl2qjnk7vi3nph-sleuthkit-4.6.1
basename: invalid option -- 'w'
Try 'basename --help' for more information.
basename: invalid option -- 'w'
Try 'basename --help' for more information.
checking for references to /build in /nix/store/wz22gaqz38sxab64smvl2qjnk7vi3nph-sleuthkit-4.6.1...
```
