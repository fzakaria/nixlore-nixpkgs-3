From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: provide multiple src url mirrors
Date: Mon, 11 Jun 2018 23:43:37 +0000
Message-ID: <41871.c396420584@nixpkgs.nixlore.dev>
In-Reply-To: <41871@nixpkgs.nixlore.dev>
References: <41871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41871#issuecomment-396420584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41871&attempt_id=23da4dd1-9fd0-4a08-abb5-aff2dcc99916)

Attempted: mariadb, mariadb.connector-c

Partial log (click to expand)
```
these paths will be fetched (29.11 MiB download, 220.60 MiB unpacked):
  /nix/store/a0wayl52sqsv7zgsy8nkz4k4qb1w1693-mariadb-10.2.15
  /nix/store/il1c2yp4najjqqxy6sqbcn2y3s79nzw1-judy-1.0.5
copying path '/nix/store/il1c2yp4najjqqxy6sqbcn2y3s79nzw1-judy-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/a0wayl52sqsv7zgsy8nkz4k4qb1w1693-mariadb-10.2.15' from 'https://cache.nixos.org'...
/nix/store/a0wayl52sqsv7zgsy8nkz4k4qb1w1693-mariadb-10.2.15
/nix/store/kj5j2mv6f16a0fx7sdfbbill0slhndsm-mariadb-connector-c-2.3.5
```
