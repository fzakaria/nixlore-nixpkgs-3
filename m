From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] firefox{,-bin}: 62.0.3 -> 63.0 & nss: 3.38-> 3.39
Date: Wed, 24 Oct 2018 16:58:56 +0000
Message-ID: <49044.c432741586@nixpkgs.nixlore.dev>
In-Reply-To: <49044@nixpkgs.nixlore.dev>
References: <49044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49044#issuecomment-432741586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49044&attempt_id=96be7435-f689-4f24-b63b-b995b079f072)

Attempted: nss

Partial log (click to expand)
```
    5b 26 02 0c
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/z3m6a4jy24w59i4n4rf2fcnvakfyk5ya-nss-3.39/bin to /nix/store/3qf23s6dmhj97v2wb2c2kbaszhdzsir7-nss-3.39-tools/bin
rmdir: failed to remove '/nix/store/z3m6a4jy24w59i4n4rf2fcnvakfyk5ya-nss-3.39': Directory not empty
Moving /nix/store/3qf23s6dmhj97v2wb2c2kbaszhdzsir7-nss-3.39-tools/bin/nss-config to /nix/store/3f0j1ddk7vgwpa5k3h4gffdy33mc3ax0-nss-3.39-dev/bin/nss-config
rmdir: failed to remove '/nix/store/3qf23s6dmhj97v2wb2c2kbaszhdzsir7-nss-3.39-tools/bin': Directory not empty
Moving /nix/store/z3m6a4jy24w59i4n4rf2fcnvakfyk5ya-nss-3.39/lib/libcrmf.a to /nix/store/3f0j1ddk7vgwpa5k3h4gffdy33mc3ax0-nss-3.39-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/z3m6a4jy24w59i4n4rf2fcnvakfyk5ya-nss-3.39/lib': Directory not empty
/nix/store/z3m6a4jy24w59i4n4rf2fcnvakfyk5ya-nss-3.39
```
