From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix build packages edk2 and bazaar
Date: Wed, 01 Aug 2018 09:50:21 +0000
Message-ID: <44298.c409519101@nixpkgs.nixlore.dev>
In-Reply-To: <44298@nixpkgs.nixlore.dev>
References: <44298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44298#issuecomment-409519101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44298&attempt_id=e9be1460-beba-45c2-a94c-19583a73166f)

Attempted: bazaar, edk2

Partial log (click to expand)
```
shrinking /nix/store/f7yxv38yb5l4jnfmcfbizjq9hsz3j6yp-bazaar-2.7.0/lib/python2.7/site-packages/bzrlib/_simple_set_pyx.so
shrinking /nix/store/f7yxv38yb5l4jnfmcfbizjq9hsz3j6yp-bazaar-2.7.0/lib/python2.7/site-packages/bzrlib/_static_tuple_c.so
gzipping man pages under /nix/store/f7yxv38yb5l4jnfmcfbizjq9hsz3j6yp-bazaar-2.7.0/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f7yxv38yb5l4jnfmcfbizjq9hsz3j6yp-bazaar-2.7.0/lib  /nix/store/f7yxv38yb5l4jnfmcfbizjq9hsz3j6yp-bazaar-2.7.0/bin
patching script interpreter paths in /nix/store/f7yxv38yb5l4jnfmcfbizjq9hsz3j6yp-bazaar-2.7.0
checking for references to /build in /nix/store/f7yxv38yb5l4jnfmcfbizjq9hsz3j6yp-bazaar-2.7.0...
wrapping `/nix/store/f7yxv38yb5l4jnfmcfbizjq9hsz3j6yp-bazaar-2.7.0/bin/bzr'...
/nix/store/f7yxv38yb5l4jnfmcfbizjq9hsz3j6yp-bazaar-2.7.0
/nix/store/vdd4311jzrr1axix2z2ricfbnd3ivl3h-edk2-2017-12-05
```
