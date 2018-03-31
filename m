From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bftpd: 4.8 -> 4.9
Date: Sat, 31 Mar 2018 22:44:56 +0000
Message-ID: <38262.c377728739@nixpkgs.nixlore.dev>
In-Reply-To: <38262@nixpkgs.nixlore.dev>
References: <38262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38262#issuecomment-377728739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38262&attempt_id=49f2112b-15da-484a-b871-137bed9409bf)

Attempted: bftpd

Partial log (click to expand)
```
moving /nix/store/zz1333nl5jfypvslxfvpk655r3fwb75h-bftpd-4.9/man to /nix/store/zz1333nl5jfypvslxfvpk655r3fwb75h-bftpd-4.9/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/zz1333nl5jfypvslxfvpk655r3fwb75h-bftpd-4.9
shrinking /nix/store/zz1333nl5jfypvslxfvpk655r3fwb75h-bftpd-4.9/sbin/bftpd
gzipping man pages under /nix/store/zz1333nl5jfypvslxfvpk655r3fwb75h-bftpd-4.9/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zz1333nl5jfypvslxfvpk655r3fwb75h-bftpd-4.9/sbin
patching script interpreter paths in /nix/store/zz1333nl5jfypvslxfvpk655r3fwb75h-bftpd-4.9
checking for references to /build in /nix/store/zz1333nl5jfypvslxfvpk655r3fwb75h-bftpd-4.9...
moving /nix/store/zz1333nl5jfypvslxfvpk655r3fwb75h-bftpd-4.9/sbin/* to /nix/store/zz1333nl5jfypvslxfvpk655r3fwb75h-bftpd-4.9/bin
/nix/store/zz1333nl5jfypvslxfvpk655r3fwb75h-bftpd-4.9
```
