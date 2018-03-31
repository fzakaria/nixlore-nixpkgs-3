From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdparm: 9.55 -> 9.56
Date: Sat, 31 Mar 2018 15:13:18 +0000
Message-ID: <38232.c377699869@nixpkgs.nixlore.dev>
In-Reply-To: <38232@nixpkgs.nixlore.dev>
References: <38232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38232#issuecomment-377699869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38232&attempt_id=1a31c58b-8877-4ed0-9347-d9f066e5bab4)

Attempted: hdparm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zf356wq0lkizbrih9aa2wdf3452fpz3d-hdparm-9.56
shrinking /nix/store/zf356wq0lkizbrih9aa2wdf3452fpz3d-hdparm-9.56/sbin/hdparm
gzipping man pages under /nix/store/zf356wq0lkizbrih9aa2wdf3452fpz3d-hdparm-9.56/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zf356wq0lkizbrih9aa2wdf3452fpz3d-hdparm-9.56/sbin
patching script interpreter paths in /nix/store/zf356wq0lkizbrih9aa2wdf3452fpz3d-hdparm-9.56
checking for references to /build in /nix/store/zf356wq0lkizbrih9aa2wdf3452fpz3d-hdparm-9.56...
moving /nix/store/zf356wq0lkizbrih9aa2wdf3452fpz3d-hdparm-9.56/sbin/* to /nix/store/zf356wq0lkizbrih9aa2wdf3452fpz3d-hdparm-9.56/bin
/nix/store/zf356wq0lkizbrih9aa2wdf3452fpz3d-hdparm-9.56
```
