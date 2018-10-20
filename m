From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: fix up paths to {chroot,unshare}, small clean up
Date: Sat, 20 Oct 2018 17:57:43 +0000
Message-ID: <48754.c431604505@nixpkgs.nixlore.dev>
In-Reply-To: <48754@nixpkgs.nixlore.dev>
References: <48754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48754#issuecomment-431604505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48754&attempt_id=727614bf-2fff-4cc8-892d-f8ab20782fe1)

Attempted: debootstrap

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/140ps4yjilb60bwmrdjqipkib3cjfg00-debootstrap-1.0.109/man to /nix/store/140ps4yjilb60bwmrdjqipkib3cjfg00-debootstrap-1.0.109/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/140ps4yjilb60bwmrdjqipkib3cjfg00-debootstrap-1.0.109
gzipping man pages under /nix/store/140ps4yjilb60bwmrdjqipkib3cjfg00-debootstrap-1.0.109/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/140ps4yjilb60bwmrdjqipkib3cjfg00-debootstrap-1.0.109/bin
patching script interpreter paths in /nix/store/140ps4yjilb60bwmrdjqipkib3cjfg00-debootstrap-1.0.109
/nix/store/140ps4yjilb60bwmrdjqipkib3cjfg00-debootstrap-1.0.109/bin/.debootstrap-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/140ps4yjilb60bwmrdjqipkib3cjfg00-debootstrap-1.0.109...
/nix/store/140ps4yjilb60bwmrdjqipkib3cjfg00-debootstrap-1.0.109
```
