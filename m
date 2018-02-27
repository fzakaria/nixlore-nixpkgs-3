From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtermkey: 0.19 -> 0.20
Date: Tue, 27 Feb 2018 06:06:32 +0000
Message-ID: <35808.c368758193@nixpkgs.nixlore.dev>
In-Reply-To: <35808@nixpkgs.nixlore.dev>
References: <35808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35808#issuecomment-368758193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35808&attempt_id=23518aa8-6e55-400d-9e6d-87021a0ac9e1)

Partial log (click to expand)
```
ln -sf termkey_getkey.3.gz /nix/store/92i4arnbawyl2r9wyxa3qylcfnivzdiy-libtermkey-0.20/share/man/man3/termkey_getkey_force.3.gz
ln -sf termkey_start.3.gz /nix/store/92i4arnbawyl2r9wyxa3qylcfnivzdiy-libtermkey-0.20/share/man/man3/termkey_stop.3.gz
ln -sf termkey_start.3.gz /nix/store/92i4arnbawyl2r9wyxa3qylcfnivzdiy-libtermkey-0.20/share/man/man3/termkey_is_started.3.gz
/nix/store/gsarznl9jdshg7iq18idyj5pzlixmrgr-libtool-2.4.6/bin/libtool --mode=finish /nix/store/92i4arnbawyl2r9wyxa3qylcfnivzdiy-libtermkey-0.20/lib
post-installation fixup
gzipping man pages under /nix/store/92i4arnbawyl2r9wyxa3qylcfnivzdiy-libtermkey-0.20/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/92i4arnbawyl2r9wyxa3qylcfnivzdiy-libtermkey-0.20/lib
patching script interpreter paths in /nix/store/92i4arnbawyl2r9wyxa3qylcfnivzdiy-libtermkey-0.20
/nix/store/92i4arnbawyl2r9wyxa3qylcfnivzdiy-libtermkey-0.20
```
