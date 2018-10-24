From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] firefox{,-bin}: 62.0.3 -> 63.0 & nss: 3.38-> 3.39
Date: Wed, 24 Oct 2018 17:01:28 +0000
Message-ID: <49044.c432742742@nixpkgs.nixlore.dev>
In-Reply-To: <49044@nixpkgs.nixlore.dev>
References: <49044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49044#issuecomment-432742742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49044&attempt_id=59b2c641-0b8e-4dc8-af4d-0a8e52358e26)

Attempted: nss

Partial log (click to expand)
```
    d9 af e2 ba
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/c0c43vynnlb7gikgga5m4k8m1j2qck60-nss-3.39/bin to /nix/store/4byw7h44l8d3jmrwvdlaxsa1qzm90d9l-nss-3.39-tools/bin
rmdir: failed to remove '/nix/store/c0c43vynnlb7gikgga5m4k8m1j2qck60-nss-3.39': Directory not empty
Moving /nix/store/4byw7h44l8d3jmrwvdlaxsa1qzm90d9l-nss-3.39-tools/bin/nss-config to /nix/store/6kf35zbhfw813d8syxby9frbxh8033gx-nss-3.39-dev/bin/nss-config
rmdir: failed to remove '/nix/store/4byw7h44l8d3jmrwvdlaxsa1qzm90d9l-nss-3.39-tools/bin': Directory not empty
Moving /nix/store/c0c43vynnlb7gikgga5m4k8m1j2qck60-nss-3.39/lib/libcrmf.a to /nix/store/6kf35zbhfw813d8syxby9frbxh8033gx-nss-3.39-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/c0c43vynnlb7gikgga5m4k8m1j2qck60-nss-3.39/lib': Directory not empty
/nix/store/c0c43vynnlb7gikgga5m4k8m1j2qck60-nss-3.39
```
