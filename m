From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgt: 1.0.63 -> 1.0.73
Date: Wed, 28 Feb 2018 17:50:08 +0000
Message-ID: <36053.c369323588@nixpkgs.nixlore.dev>
In-Reply-To: <36053@nixpkgs.nixlore.dev>
References: <36053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36053#issuecomment-369323588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36053&attempt_id=0d9081f6-6a1e-44d9-83c8-b735b44f4ac7)

Partial log (click to expand)
```
shrinking /nix/store/15hkd9gsp0kk06gli9qw6d87kw0rsay1-tgt-1.0.73/sbin/tgtadm
shrinking /nix/store/15hkd9gsp0kk06gli9qw6d87kw0rsay1-tgt-1.0.73/sbin/tgtd
gzipping man pages under /nix/store/15hkd9gsp0kk06gli9qw6d87kw0rsay1-tgt-1.0.73/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/15hkd9gsp0kk06gli9qw6d87kw0rsay1-tgt-1.0.73/sbin
patching script interpreter paths in /nix/store/15hkd9gsp0kk06gli9qw6d87kw0rsay1-tgt-1.0.73
/nix/store/15hkd9gsp0kk06gli9qw6d87kw0rsay1-tgt-1.0.73/sbin/tgt-setup-lun: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/15hkd9gsp0kk06gli9qw6d87kw0rsay1-tgt-1.0.73...
moving /nix/store/15hkd9gsp0kk06gli9qw6d87kw0rsay1-tgt-1.0.73/sbin/* to /nix/store/15hkd9gsp0kk06gli9qw6d87kw0rsay1-tgt-1.0.73/bin
/nix/store/15hkd9gsp0kk06gli9qw6d87kw0rsay1-tgt-1.0.73
```
