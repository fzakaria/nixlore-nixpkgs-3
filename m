From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.90.1 -> 4.91
Date: Tue, 17 Apr 2018 10:16:22 +0000
Message-ID: <39053.c381935526@nixpkgs.nixlore.dev>
In-Reply-To: <39053@nixpkgs.nixlore.dev>
References: <39053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39053#issuecomment-381935526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39053&attempt_id=0850e4c7-beeb-4de7-b595-0fff7084f063)

Attempted: exim

Partial log (click to expand)
```
gzipping man pages under /nix/store/8dn8r8szcjvgkaanp35ml2ms31r92jrd-exim-4.91/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8dn8r8szcjvgkaanp35ml2ms31r92jrd-exim-4.91/bin
patching script interpreter paths in /nix/store/8dn8r8szcjvgkaanp35ml2ms31r92jrd-exim-4.91
/nix/store/8dn8r8szcjvgkaanp35ml2ms31r92jrd-exim-4.91/bin/exim_checkaccess: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/8dn8r8szcjvgkaanp35ml2ms31r92jrd-exim-4.91/bin/exinext: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/8dn8r8szcjvgkaanp35ml2ms31r92jrd-exim-4.91/bin/exicyclog: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/8dn8r8szcjvgkaanp35ml2ms31r92jrd-exim-4.91/bin/exiwhat: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/8dn8r8szcjvgkaanp35ml2ms31r92jrd-exim-4.91...
/nix/store/8dn8r8szcjvgkaanp35ml2ms31r92jrd-exim-4.91
```
