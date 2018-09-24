From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.elasticsearch-dsl: 0.0.9 -> 6.2.1
Date: Mon, 24 Sep 2018 19:39:30 +0000
Message-ID: <47283.c424099070@nixpkgs.nixlore.dev>
In-Reply-To: <47283@nixpkgs.nixlore.dev>
References: <47283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47283#issuecomment-424099070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47283&attempt_id=9e922f9a-05b8-4624-82b3-f4e3d6946715)

Attempted: python.pkgs.elasticsearch-dsl

Partial log (click to expand)
```
building '/nix/store/klr9ch3lrafykrv9cvjx0zxxq9qi2w5d-elasticsearch-dsl-6.2.1.tar.gz.drv'...
copying path '/nix/store/ix7g81r2xfka6b14xdcy0gkqia5i05vn-python2.7-python-dateutil-2.7.3' from 'https://cache.nixos.org'...
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: Resource temporarily unavailable
builder for '/nix/store/klr9ch3lrafykrv9cvjx0zxxq9qi2w5d-elasticsearch-dsl-6.2.1.tar.gz.drv' failed with exit code 254
cannot build derivation '/nix/store/fxw3lc05fqyhsm6gis895l7qnka6gmhf-python2.7-elasticsearch-dsl-6.2.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fxw3lc05fqyhsm6gis895l7qnka6gmhf-python2.7-elasticsearch-dsl-6.2.1.drv' failed
```
