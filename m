From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.25 -> 1.8.25p1 (bugfix for systems w/o ppoll)
Date: Sat, 15 Sep 2018 06:57:40 +0000
Message-ID: <46682.c421536548@nixpkgs.nixlore.dev>
In-Reply-To: <46682@nixpkgs.nixlore.dev>
References: <46682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46682#issuecomment-421536548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46682&attempt_id=b629cb14-17fd-466d-b85e-14867aa8390a)

Attempted: sudo

Partial log (click to expand)
```
shrinking /nix/store/b4pwf70v34vz16jx57pxg9y79g319mrs-sudo-1.8.25p1/libexec/sudo/sudoers.so
shrinking /nix/store/b4pwf70v34vz16jx57pxg9y79g319mrs-sudo-1.8.25p1/libexec/sudo/group_file.so
shrinking /nix/store/b4pwf70v34vz16jx57pxg9y79g319mrs-sudo-1.8.25p1/libexec/sudo/libsudo_util.so.0.0.0
gzipping man pages under /nix/store/b4pwf70v34vz16jx57pxg9y79g319mrs-sudo-1.8.25p1/share/man/
strip is /nix/store/671cv9iar3sh3icjq4vhi9msk4hp2x0z-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b4pwf70v34vz16jx57pxg9y79g319mrs-sudo-1.8.25p1/libexec  /nix/store/b4pwf70v34vz16jx57pxg9y79g319mrs-sudo-1.8.25p1/bin  /nix/store/b4pwf70v34vz16jx57pxg9y79g319mrs-sudo-1.8.25p1/sbin
patching script interpreter paths in /nix/store/b4pwf70v34vz16jx57pxg9y79g319mrs-sudo-1.8.25p1
checking for references to /build in /nix/store/b4pwf70v34vz16jx57pxg9y79g319mrs-sudo-1.8.25p1...
moving /nix/store/b4pwf70v34vz16jx57pxg9y79g319mrs-sudo-1.8.25p1/sbin/* to /nix/store/b4pwf70v34vz16jx57pxg9y79g319mrs-sudo-1.8.25p1/bin
/nix/store/b4pwf70v34vz16jx57pxg9y79g319mrs-sudo-1.8.25p1
```
