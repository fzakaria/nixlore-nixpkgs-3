From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doom-bcc-git: init at 2018.01.04
Date: Sat, 03 Feb 2018 23:44:07 +0000
Message-ID: <34572.c362866598@nixpkgs.nixlore.dev>
In-Reply-To: <34572@nixpkgs.nixlore.dev>
References: <34572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34572#issuecomment-362866598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34572&attempt_id=dfa2bc31-6bd0-451a-8342-84a9e8831020)

Partial log (click to expand)
```
'lib/zcommon/master.bcs' -> '/nix/store/r3v6dz5fl3ld1dgjnq51z2af0p267s7y-doom-bcc-git-0.8.0.2018.01.04/lib/bcc/zcommon/master.bcs'
'lib/zcommon/zandronum.bcs' -> '/nix/store/r3v6dz5fl3ld1dgjnq51z2af0p267s7y-doom-bcc-git-0.8.0.2018.01.04/lib/bcc/zcommon/zandronum.bcs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r3v6dz5fl3ld1dgjnq51z2af0p267s7y-doom-bcc-git-0.8.0.2018.01.04
shrinking /nix/store/r3v6dz5fl3ld1dgjnq51z2af0p267s7y-doom-bcc-git-0.8.0.2018.01.04/bin/bcc
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r3v6dz5fl3ld1dgjnq51z2af0p267s7y-doom-bcc-git-0.8.0.2018.01.04/lib  /nix/store/r3v6dz5fl3ld1dgjnq51z2af0p267s7y-doom-bcc-git-0.8.0.2018.01.04/bin
patching script interpreter paths in /nix/store/r3v6dz5fl3ld1dgjnq51z2af0p267s7y-doom-bcc-git-0.8.0.2018.01.04
checking for references to /build in /nix/store/r3v6dz5fl3ld1dgjnq51z2af0p267s7y-doom-bcc-git-0.8.0.2018.01.04...
/nix/store/r3v6dz5fl3ld1dgjnq51z2af0p267s7y-doom-bcc-git-0.8.0.2018.01.04
```
