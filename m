From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lftp: 4.8.3 -> 4.8.4
Date: Wed, 08 Aug 2018 20:47:33 +0000
Message-ID: <44754.c411546845@nixpkgs.nixlore.dev>
In-Reply-To: <44754@nixpkgs.nixlore.dev>
References: <44754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44754#issuecomment-411546845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44754&attempt_id=e720e99f-f83f-4ea7-ae41-271a7d013c22)

Attempted: lftp

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/r3iicrkaw9li49n1rjarkgp1zxacps4y-lftp-4.8.4/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r3iicrkaw9li49n1rjarkgp1zxacps4y-lftp-4.8.4/lib  /nix/store/r3iicrkaw9li49n1rjarkgp1zxacps4y-lftp-4.8.4/bin
patching script interpreter paths in /nix/store/r3iicrkaw9li49n1rjarkgp1zxacps4y-lftp-4.8.4
/nix/store/r3iicrkaw9li49n1rjarkgp1zxacps4y-lftp-4.8.4/bin/lftpget: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/r3iicrkaw9li49n1rjarkgp1zxacps4y-lftp-4.8.4/share/lftp/import-ncftp: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/r3iicrkaw9li49n1rjarkgp1zxacps4y-lftp-4.8.4/share/lftp/import-netscape: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/r3iicrkaw9li49n1rjarkgp1zxacps4y-lftp-4.8.4/share/lftp/xdg-move: interpreter directive changed from "/bin/bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
/nix/store/r3iicrkaw9li49n1rjarkgp1zxacps4y-lftp-4.8.4
```
