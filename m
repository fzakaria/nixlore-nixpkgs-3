From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: provide multiple src url mirrors
Date: Sun, 24 Jun 2018 19:07:29 +0000
Message-ID: <41871.c399779758@nixpkgs.nixlore.dev>
In-Reply-To: <41871@nixpkgs.nixlore.dev>
References: <41871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41871#issuecomment-399779758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41871&attempt_id=75c96a79-ba46-4b3e-a127-2a64a3d597d4)

Attempted: mariadb, mariadb.connector-c

Partial log (click to expand)
```
these paths will be fetched (31.58 MiB download, 226.27 MiB unpacked):
  /nix/store/ms6af062lws30lq4p1ix40d9nq346040-mariadb-10.2.15
  /nix/store/ychaas7qmvk71xxms1pp69a44fbmhcgi-judy-1.0.5
copying path '/nix/store/ychaas7qmvk71xxms1pp69a44fbmhcgi-judy-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/ms6af062lws30lq4p1ix40d9nq346040-mariadb-10.2.15' from 'https://cache.nixos.org'...
/nix/store/ms6af062lws30lq4p1ix40d9nq346040-mariadb-10.2.15
/nix/store/ky9zcgf91j4i50z7l8myg4l1l4wzabbm-mariadb-connector-c-2.3.6
```
