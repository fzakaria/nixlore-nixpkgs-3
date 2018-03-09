From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput-gestures: 2.32 -> 2.33
Date: Fri, 09 Mar 2018 06:25:10 +0000
Message-ID: <36608.c371725142@nixpkgs.nixlore.dev>
In-Reply-To: <36608@nixpkgs.nixlore.dev>
References: <36608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36608#issuecomment-371725142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36608&attempt_id=c2d1b861-0be1-40c7-ab96-9cbd85684b14)

Partial log (click to expand)
```
install: creating directory '/nix/store/rvmn7z6yld3rfv4xv3zsgcr87c576x0n-libinput-gestures-2.33/share/doc/libinput-gestures'
'README.md' -> '/nix/store/rvmn7z6yld3rfv4xv3zsgcr87c576x0n-libinput-gestures-2.33/share/doc/libinput-gestures/README.md'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rvmn7z6yld3rfv4xv3zsgcr87c576x0n-libinput-gestures-2.33
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rvmn7z6yld3rfv4xv3zsgcr87c576x0n-libinput-gestures-2.33/bin
patching script interpreter paths in /nix/store/rvmn7z6yld3rfv4xv3zsgcr87c576x0n-libinput-gestures-2.33
/nix/store/rvmn7z6yld3rfv4xv3zsgcr87c576x0n-libinput-gestures-2.33/bin/libinput-gestures-setup: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/rvmn7z6yld3rfv4xv3zsgcr87c576x0n-libinput-gestures-2.33...
/nix/store/rvmn7z6yld3rfv4xv3zsgcr87c576x0n-libinput-gestures-2.33
```
