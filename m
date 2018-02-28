From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgt: 1.0.63 -> 1.0.73
Date: Wed, 28 Feb 2018 04:41:07 +0000
Message-ID: <36053.c369119671@nixpkgs.nixlore.dev>
In-Reply-To: <36053@nixpkgs.nixlore.dev>
References: <36053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36053#issuecomment-369119671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36053&attempt_id=0ba5158d-c100-4ba7-8725-517e0c4f85f2)

Partial log (click to expand)
```
shrinking /nix/store/65rigw0ss2lj29y55xxf6cfwbs00g01j-tgt-1.0.73/sbin/tgtd
shrinking /nix/store/65rigw0ss2lj29y55xxf6cfwbs00g01j-tgt-1.0.73/sbin/tgtimg
gzipping man pages under /nix/store/65rigw0ss2lj29y55xxf6cfwbs00g01j-tgt-1.0.73/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/65rigw0ss2lj29y55xxf6cfwbs00g01j-tgt-1.0.73/sbin 
patching script interpreter paths in /nix/store/65rigw0ss2lj29y55xxf6cfwbs00g01j-tgt-1.0.73
/nix/store/65rigw0ss2lj29y55xxf6cfwbs00g01j-tgt-1.0.73/sbin/tgt-setup-lun: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-tgt-1.0.73.drv-0 in /nix/store/65rigw0ss2lj29y55xxf6cfwbs00g01j-tgt-1.0.73...
moving /nix/store/65rigw0ss2lj29y55xxf6cfwbs00g01j-tgt-1.0.73/sbin/* to /nix/store/65rigw0ss2lj29y55xxf6cfwbs00g01j-tgt-1.0.73/bin
/nix/store/65rigw0ss2lj29y55xxf6cfwbs00g01j-tgt-1.0.73
```
