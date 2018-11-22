From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LizardFS: 3.11.3 -> 3.12.0, add Berkeley DB support
Date: Thu, 22 Nov 2018 14:12:14 +0000
Message-ID: <50904.c441042313@nixpkgs.nixlore.dev>
In-Reply-To: <50904@nixpkgs.nixlore.dev>
References: <50904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50904#issuecomment-441042313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50904&attempt_id=f4c625a8-3b7b-4037-b1d2-71fa5dd6643f)

Attempted: lizardfs

Partial log (click to expand)
```
shrinking /nix/store/1fs5s72wcvpvb7jfmd5598ll2mijsahj-lizardfs-3.12.0/sbin/mfsmetalogger
gzipping man pages under /nix/store/1fs5s72wcvpvb7jfmd5598ll2mijsahj-lizardfs-3.12.0/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1fs5s72wcvpvb7jfmd5598ll2mijsahj-lizardfs-3.12.0/bin  /nix/store/1fs5s72wcvpvb7jfmd5598ll2mijsahj-lizardfs-3.12.0/sbin
patching script interpreter paths in /nix/store/1fs5s72wcvpvb7jfmd5598ll2mijsahj-lizardfs-3.12.0
/nix/store/1fs5s72wcvpvb7jfmd5598ll2mijsahj-lizardfs-3.12.0/bin/mfstools.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
/nix/store/1fs5s72wcvpvb7jfmd5598ll2mijsahj-lizardfs-3.12.0/sbin/mfsrestoremaster: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/1fs5s72wcvpvb7jfmd5598ll2mijsahj-lizardfs-3.12.0...
moving /nix/store/1fs5s72wcvpvb7jfmd5598ll2mijsahj-lizardfs-3.12.0/sbin/* to /nix/store/1fs5s72wcvpvb7jfmd5598ll2mijsahj-lizardfs-3.12.0/bin
/nix/store/1fs5s72wcvpvb7jfmd5598ll2mijsahj-lizardfs-3.12.0
```
