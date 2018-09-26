From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paxctl: Fix darwin and cross and use for linux cross
Date: Wed, 26 Sep 2018 16:07:13 +0000
Message-ID: <47395.c424774426@nixpkgs.nixlore.dev>
In-Reply-To: <47395@nixpkgs.nixlore.dev>
References: <47395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47395#issuecomment-424774426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47395&attempt_id=007aba76-1222-407b-948e-8362ce3b98f6)

Attempted: paxctl

Partial log (click to expand)
```
install flags: SHELL=/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash DESTDIR=\$\(out\) MANDIR=share/man/man1 install
install -D  --mode a=rx paxctl /nix/store/hxjvmz7gfidas8ncz7h06z89q4n55bs2-paxctl-0.9/sbin/paxctl
install -D  --mode a=r paxctl.1 /nix/store/hxjvmz7gfidas8ncz7h06z89q4n55bs2-paxctl-0.9/share/man/man1/paxctl.1
post-installation fixup
gzipping man pages under /nix/store/hxjvmz7gfidas8ncz7h06z89q4n55bs2-paxctl-0.9/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hxjvmz7gfidas8ncz7h06z89q4n55bs2-paxctl-0.9/sbin
patching script interpreter paths in /nix/store/hxjvmz7gfidas8ncz7h06z89q4n55bs2-paxctl-0.9
moving /nix/store/hxjvmz7gfidas8ncz7h06z89q4n55bs2-paxctl-0.9/sbin/* to /nix/store/hxjvmz7gfidas8ncz7h06z89q4n55bs2-paxctl-0.9/bin
/nix/store/hxjvmz7gfidas8ncz7h06z89q4n55bs2-paxctl-0.9
```
