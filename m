From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Fri, 12 Oct 2018 21:19:43 +0000
Message-ID: <47965.c429465540@nixpkgs.nixlore.dev>
In-Reply-To: <47965@nixpkgs.nixlore.dev>
References: <47965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47965#issuecomment-429465540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47965&attempt_id=1f788a3d-7223-4845-8d29-6cfc4074c43a)

Attempted: zstd, borgbackup

Partial log (click to expand)
```
make: Leaving directory '/private/tmp/nix-build-borgbackup-1.1.7.drv-0/borgbackup-1.1.7/docs'
post-installation fixup
gzipping man pages under /nix/store/0b2pxd46kwwzbdmgayym2jm77360zqky-borgbackup-1.1.7/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0b2pxd46kwwzbdmgayym2jm77360zqky-borgbackup-1.1.7/lib  /nix/store/0b2pxd46kwwzbdmgayym2jm77360zqky-borgbackup-1.1.7/bin
patching script interpreter paths in /nix/store/0b2pxd46kwwzbdmgayym2jm77360zqky-borgbackup-1.1.7
wrapping `/nix/store/0b2pxd46kwwzbdmgayym2jm77360zqky-borgbackup-1.1.7/bin/borg'...
wrapping `/nix/store/0b2pxd46kwwzbdmgayym2jm77360zqky-borgbackup-1.1.7/bin/borgfs'...
/nix/store/ydnzkhfk5p9wizh6gx0h1ld7cp6l380l-zstd-1.3.6
/nix/store/0b2pxd46kwwzbdmgayym2jm77360zqky-borgbackup-1.1.7
```
