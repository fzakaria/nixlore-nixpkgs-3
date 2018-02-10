From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix build failures with DBD-SQLite
Date: Sat, 10 Feb 2018 08:20:12 +0000
Message-ID: <34688.c364635342@nixpkgs.nixlore.dev>
In-Reply-To: <34688@nixpkgs.nixlore.dev>
References: <34688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34688#issuecomment-364635342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34688&attempt_id=e486491c-6cbc-4028-860f-1c7320815d30)

Partial log (click to expand)
```
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v6rbwgj911n6x7wmz3x52nic3scb03jf-perl-DBD-SQLite-1.55_07/lib
patching script interpreter paths in /nix/store/v6rbwgj911n6x7wmz3x52nic3scb03jf-perl-DBD-SQLite-1.55_07
checking for references to /build in /nix/store/v6rbwgj911n6x7wmz3x52nic3scb03jf-perl-DBD-SQLite-1.55_07...
shrinking RPATHs of ELF executables and libraries in /nix/store/5k2wiqxy2z79j6givc9r7nii85dmnz0p-perl-DBD-SQLite-1.55_07-devdoc
gzipping man pages under /nix/store/5k2wiqxy2z79j6givc9r7nii85dmnz0p-perl-DBD-SQLite-1.55_07-devdoc/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/5k2wiqxy2z79j6givc9r7nii85dmnz0p-perl-DBD-SQLite-1.55_07-devdoc
checking for references to /build in /nix/store/5k2wiqxy2z79j6givc9r7nii85dmnz0p-perl-DBD-SQLite-1.55_07-devdoc...
/nix/store/v6rbwgj911n6x7wmz3x52nic3scb03jf-perl-DBD-SQLite-1.55_07
```
