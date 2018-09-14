From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx, postgresql: give corresponding groups permission to read
Date: Fri, 14 Sep 2018 19:12:59 +0000
Message-ID: <46670.c421457238@nixpkgs.nixlore.dev>
In-Reply-To: <46670@nixpkgs.nixlore.dev>
References: <46670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46670#issuecomment-421457238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46670&attempt_id=7aa459b6-967b-4279-81f8-6a7dd3db1ce9)

Attempted: nginx, postgresql

Partial log (click to expand)
```
  /nix/store/pkai797axp37ywg0ibmfw2pvj1v4r2nm-postgresql-9.6.10
  /nix/store/qfny603fz9fz3zhlhxf9z2v9r0n1hf8k-geoip-1.6.12
copying path '/nix/store/4w2zbpv9ihl36kbpp6w5d1x33gp5ivfh-source' from 'https://cache.nixos.org'...
copying path '/nix/store/c1d0qwva4ncx3473pl336q3fbjs5qslr-source' from 'https://cache.nixos.org'...
copying path '/nix/store/jsqrk045m09i136mgcfjfai8i05nq14c-source' from 'https://cache.nixos.org'...
copying path '/nix/store/qfny603fz9fz3zhlhxf9z2v9r0n1hf8k-geoip-1.6.12' from 'https://cache.nixos.org'...
copying path '/nix/store/pkai797axp37ywg0ibmfw2pvj1v4r2nm-postgresql-9.6.10' from 'https://cache.nixos.org'...
copying path '/nix/store/35z7kah7qa1gi8s8wfj63xyzk94ys6sf-nginx-1.14.0' from 'https://cache.nixos.org'...
/nix/store/35z7kah7qa1gi8s8wfj63xyzk94ys6sf-nginx-1.14.0
/nix/store/pkai797axp37ywg0ibmfw2pvj1v4r2nm-postgresql-9.6.10
```
