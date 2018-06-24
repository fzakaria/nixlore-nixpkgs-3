From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: provide multiple src url mirrors
Date: Sun, 24 Jun 2018 19:07:40 +0000
Message-ID: <41871.c399779774@nixpkgs.nixlore.dev>
In-Reply-To: <41871@nixpkgs.nixlore.dev>
References: <41871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41871#issuecomment-399779774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41871&attempt_id=8299b8d0-b78b-4b35-a032-10d904712064)

Attempted: mariadb, mariadb.connector-c

Partial log (click to expand)
```
these paths will be fetched (29.09 MiB download, 220.60 MiB unpacked):
  /nix/store/32ks8vmhfml55nf435hd48pm9158a3cs-judy-1.0.5
  /nix/store/zj35a34b9xq2223zvalzydnjx1x5rkqc-mariadb-10.2.15
copying path '/nix/store/32ks8vmhfml55nf435hd48pm9158a3cs-judy-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/zj35a34b9xq2223zvalzydnjx1x5rkqc-mariadb-10.2.15' from 'https://cache.nixos.org'...
/nix/store/zj35a34b9xq2223zvalzydnjx1x5rkqc-mariadb-10.2.15
/nix/store/4vv9kk7358maklx6dckvbgh2k6i2bkb6-mariadb-connector-c-2.3.6
```
