From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.6.21 -> 1.8.3
Date: Sat, 17 Mar 2018 04:40:04 +0000
Message-ID: <37213.c373893954@nixpkgs.nixlore.dev>
In-Reply-To: <37213@nixpkgs.nixlore.dev>
References: <37213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37213#issuecomment-373893954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37213&attempt_id=57502486-5345-4fd2-94c4-2ece151e19dc)

Attempted: libupnp

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-libupnp-1.8.3.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/54dv1yd3bi54ci4kvlj9j7jc1khxm1ax-libupnp-1.8.3
shrinking /nix/store/54dv1yd3bi54ci4kvlj9j7jc1khxm1ax-libupnp-1.8.3/lib/libupnp.so.10.2.0
/nix/store/54dv1yd3bi54ci4kvlj9j7jc1khxm1ax-libupnp-1.8.3
shrinking /nix/store/54dv1yd3bi54ci4kvlj9j7jc1khxm1ax-libupnp-1.8.3/lib/libixml.so.10.0.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/54dv1yd3bi54ci4kvlj9j7jc1khxm1ax-libupnp-1.8.3/lib 
patching script interpreter paths in /nix/store/54dv1yd3bi54ci4kvlj9j7jc1khxm1ax-libupnp-1.8.3
checking for references to /tmp/nix-build-libupnp-1.8.3.drv-0 in /nix/store/54dv1yd3bi54ci4kvlj9j7jc1khxm1ax-libupnp-1.8.3...
```
