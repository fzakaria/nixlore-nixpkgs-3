From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mount: do not re-prompt for password
Date: Thu, 08 Nov 2018 08:19:21 +0000
Message-ID: <49896.c436910154@nixpkgs.nixlore.dev>
In-Reply-To: <49896@nixpkgs.nixlore.dev>
References: <49896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49896#issuecomment-436910154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49896&attempt_id=26d8cd3c-56cb-42b7-aae7-c149ed24ca82)

Attempted: pam_mount

Partial log (click to expand)
```
shrinking /nix/store/dd9zyik4hxh6fdf1f8b3sfgn9g3w72k4-pam_mount-2.16/sbin/pmt-ehd
shrinking /nix/store/dd9zyik4hxh6fdf1f8b3sfgn9g3w72k4-pam_mount-2.16/sbin/pmvarrun
shrinking /nix/store/dd9zyik4hxh6fdf1f8b3sfgn9g3w72k4-pam_mount-2.16/sbin/mount.crypt
gzipping man pages under /nix/store/dd9zyik4hxh6fdf1f8b3sfgn9g3w72k4-pam_mount-2.16/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dd9zyik4hxh6fdf1f8b3sfgn9g3w72k4-pam_mount-2.16/lib  /nix/store/dd9zyik4hxh6fdf1f8b3sfgn9g3w72k4-pam_mount-2.16/sbin
patching script interpreter paths in /nix/store/dd9zyik4hxh6fdf1f8b3sfgn9g3w72k4-pam_mount-2.16
checking for references to /build in /nix/store/dd9zyik4hxh6fdf1f8b3sfgn9g3w72k4-pam_mount-2.16...
moving /nix/store/dd9zyik4hxh6fdf1f8b3sfgn9g3w72k4-pam_mount-2.16/sbin/* to /nix/store/dd9zyik4hxh6fdf1f8b3sfgn9g3w72k4-pam_mount-2.16/bin
/nix/store/dd9zyik4hxh6fdf1f8b3sfgn9g3w72k4-pam_mount-2.16
```
