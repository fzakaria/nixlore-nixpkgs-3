From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Mon, 24 Sep 2018 15:34:58 +0000
Message-ID: <34265.c424019144@nixpkgs.nixlore.dev>
In-Reply-To: <34265@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#issuecomment-424019144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34265&attempt_id=d39c19f0-4994-43e1-9ad8-fd07c225d722)

Attempted: rabbitmq-server

Partial log (click to expand)
```
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
copying path '/nix/store/vsi0n294sn2g8r6sndjk3c7fr9pq2r5z-erlang-20.3.8' from 'https://cache.nixos.org'...
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
copying path '/nix/store/yx1sv0lqzglr4hl0i1fv76nfba285vki-elixir-1.6.6' from 'https://cache.nixos.org'...
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: Resource temporarily unavailable
builder for '/nix/store/nn45bfclc6fh4ya15axaw6ifijcrq4dq-rabbitmq-server-3.7.8.tar.xz.drv' failed with exit code 254
cannot build derivation '/nix/store/0w5f7jh3xg5jyixf4q52zgsdzxs5lhpx-rabbitmq-server-3.7.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0w5f7jh3xg5jyixf4q52zgsdzxs5lhpx-rabbitmq-server-3.7.8.drv' failed
```
