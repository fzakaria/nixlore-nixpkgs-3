From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fly: 5.4.1 -> 5.7.0
Date: Sun, 08 Dec 2019 14:31:34 +0000
Message-ID: <71484.c562954446@nixpkgs.nixlore.dev>
In-Reply-To: <71484@nixpkgs.nixlore.dev>
References: <71484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71484#issuecomment-562954446
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting this error:
```
hash mismatch in fixed-output derivation '/nix/store/lz72r0saxbbccrpy047aas17ybrs6kbf-fly-5.6.0-go-modules':
  wanted: sha256:0v3kskajwyf5c8yzwyficg2a5m54gjq0cxk1d08ix22svf8nb7x8
  got:    sha256:1dvf02z7dg2nas1fvscsrh7fqbqv0ws4hlhw88qv6m1cxba0lrcb
cannot build derivation '/nix/store/5lzwmlkr65zp2gaw2jpd9zx9yf2cgsbs-fly-5.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aw0pzrhlc61836g4al2nj3v7njrqjqb7-env.drv': 1 dependencies couldn't be built
[1 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/aw0pzrhlc61836g4al2nj3v7njrqjqb7-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71484
1 package failed to build:
fly
```
