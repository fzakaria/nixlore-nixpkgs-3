From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: fix up paths to {chroot,unshare}, small clean up
Date: Sat, 20 Oct 2018 17:57:22 +0000
Message-ID: <48754.c431604475@nixpkgs.nixlore.dev>
In-Reply-To: <48754@nixpkgs.nixlore.dev>
References: <48754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48754#issuecomment-431604475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48754&attempt_id=1319fc92-4dff-400f-a0ea-0a60b09d1bda)

Attempted: debootstrap

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/kkw51rnzjizlc4nms6jbh5jys7q84g0h-debootstrap-1.0.109/man to /nix/store/kkw51rnzjizlc4nms6jbh5jys7q84g0h-debootstrap-1.0.109/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/kkw51rnzjizlc4nms6jbh5jys7q84g0h-debootstrap-1.0.109
gzipping man pages under /nix/store/kkw51rnzjizlc4nms6jbh5jys7q84g0h-debootstrap-1.0.109/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kkw51rnzjizlc4nms6jbh5jys7q84g0h-debootstrap-1.0.109/bin
patching script interpreter paths in /nix/store/kkw51rnzjizlc4nms6jbh5jys7q84g0h-debootstrap-1.0.109
/nix/store/kkw51rnzjizlc4nms6jbh5jys7q84g0h-debootstrap-1.0.109/bin/.debootstrap-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/kkw51rnzjizlc4nms6jbh5jys7q84g0h-debootstrap-1.0.109...
/nix/store/kkw51rnzjizlc4nms6jbh5jys7q84g0h-debootstrap-1.0.109
```
