From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-color: 2.11-c -> 2.12.c
Date: Tue, 02 Oct 2018 19:02:28 +0000
Message-ID: <47674.c426392775@nixpkgs.nixlore.dev>
In-Reply-To: <47674@nixpkgs.nixlore.dev>
References: <47674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47674#issuecomment-426392775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47674&attempt_id=09fda542-0c9a-49a9-abe9-2184401aa9e5)

Attempted: i3lock-color

The following builds were skipped because they don't evaluate on x86_64-darwin: i3lock-fancy

Partial log (click to expand)
```
 /nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/install -c -m 644 ../../source/pam/i3lock '/nix/store/d5k91z5bbvxjh30d5vp8qn4z3acbnydg-i3lock-color-2.12.c/etc/pam.d'
make[2]: Leaving directory '/private/tmp/nix-build-i3lock-color-2.12.c.drv-0/source/x86_64-apple-darwin17.6.0'
make[1]: Leaving directory '/private/tmp/nix-build-i3lock-color-2.12.c.drv-0/source/x86_64-apple-darwin17.6.0'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/d5k91z5bbvxjh30d5vp8qn4z3acbnydg-i3lock-color-2.12.c/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d5k91z5bbvxjh30d5vp8qn4z3acbnydg-i3lock-color-2.12.c/bin
patching script interpreter paths in /nix/store/d5k91z5bbvxjh30d5vp8qn4z3acbnydg-i3lock-color-2.12.c
/nix/store/d5k91z5bbvxjh30d5vp8qn4z3acbnydg-i3lock-color-2.12.c
```
