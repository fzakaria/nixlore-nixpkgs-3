From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Split pinentry flavours and enable udisks2 on install media again
Date: Sat, 27 Oct 2018 16:04:00 +0000
Message-ID: <49270.c433632971@nixpkgs.nixlore.dev>
In-Reply-To: <49270@nixpkgs.nixlore.dev>
References: <49270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49270#issuecomment-433632971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49270&attempt_id=0ad9689f-a245-45e3-aa07-c83e636fbfea)

Attempted: gnupg, pinentry

Partial log (click to expand)
```
checking for references to /build in /nix/store/9fngglrik447154ij4aiz2wg47y15h6z-pinentry-1.1.0-gnome3...
shrinking RPATHs of ELF executables and libraries in /nix/store/sn3f9lyag1i12zjldls8bcaqsy7dyshi-pinentry-1.1.0-emacs
shrinking /nix/store/sn3f9lyag1i12zjldls8bcaqsy7dyshi-pinentry-1.1.0-emacs/bin/pinentry-emacs
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sn3f9lyag1i12zjldls8bcaqsy7dyshi-pinentry-1.1.0-emacs/bin
patching script interpreter paths in /nix/store/sn3f9lyag1i12zjldls8bcaqsy7dyshi-pinentry-1.1.0-emacs
checking for references to /build in /nix/store/sn3f9lyag1i12zjldls8bcaqsy7dyshi-pinentry-1.1.0-emacs...
postPatchMkspecs
/nix/store/ma2ns8m274f84ic9i2w2rdn0d4n04qzh-gnupg-2.2.10
/nix/store/bcm7g5xs9g4pikdjq50miiczhywq8m8r-pinentry-1.1.0
```
