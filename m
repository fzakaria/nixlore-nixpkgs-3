From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: 4.7.9 -> 4.7.10
Date: Sun, 21 Oct 2018 20:55:23 +0000
Message-ID: <48787.c431703157@nixpkgs.nixlore.dev>
In-Reply-To: <48787@nixpkgs.nixlore.dev>
References: <48787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48787#issuecomment-431703157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48787&attempt_id=d0417cb1-4b32-4d29-8afd-75a811272eb3)

Attempted: samba

The following builds were skipped because they don't evaluate on aarch64-linux: sambaFull

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g2myszr05ka24nvx3wfzy1165jrmakid-samba-4.7.10-dev/lib
patching script interpreter paths in /nix/store/g2myszr05ka24nvx3wfzy1165jrmakid-samba-4.7.10-dev
checking for references to /build in /nix/store/g2myszr05ka24nvx3wfzy1165jrmakid-samba-4.7.10-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/8k21c7scapjyzylra4v3lhvxh40cjb2k-samba-4.7.10-man
gzipping man pages under /nix/store/8k21c7scapjyzylra4v3lhvxh40cjb2k-samba-4.7.10-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8k21c7scapjyzylra4v3lhvxh40cjb2k-samba-4.7.10-man
checking for references to /build in /nix/store/8k21c7scapjyzylra4v3lhvxh40cjb2k-samba-4.7.10-man...
/nix/store/g0l3icnbw94xp99fnlb8pyv6zfnaskyv-samba-4.7.10
```
