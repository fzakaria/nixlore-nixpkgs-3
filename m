From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.7 -> 1.4.10
Date: Fri, 07 Sep 2018 15:38:14 +0000
Message-ID: <46319.c419479254@nixpkgs.nixlore.dev>
In-Reply-To: <46319@nixpkgs.nixlore.dev>
References: <46319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46319#issuecomment-419479254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46319&attempt_id=4aa1eabe-dea0-4840-8678-b2dcc0c0a12a)

Attempted: maxima

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/5i358z8jnb62pa5i2dxgn50k2c52q4f7-maxima-5.41.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5i358z8jnb62pa5i2dxgn50k2c52q4f7-maxima-5.41.0/lib  /nix/store/5i358z8jnb62pa5i2dxgn50k2c52q4f7-maxima-5.41.0/libexec  /nix/store/5i358z8jnb62pa5i2dxgn50k2c52q4f7-maxima-5.41.0/bin
patching script interpreter paths in /nix/store/5i358z8jnb62pa5i2dxgn50k2c52q4f7-maxima-5.41.0
/nix/store/5i358z8jnb62pa5i2dxgn50k2c52q4f7-maxima-5.41.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/5i358z8jnb62pa5i2dxgn50k2c52q4f7-maxima-5.41.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/5i358z8jnb62pa5i2dxgn50k2c52q4f7-maxima-5.41.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/5i358z8jnb62pa5i2dxgn50k2c52q4f7-maxima-5.41.0/libexec/maxima/5.41.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/5i358z8jnb62pa5i2dxgn50k2c52q4f7-maxima-5.41.0
```
