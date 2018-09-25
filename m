From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alembic: 1.7.8 -> 1.7.9
Date: Tue, 25 Sep 2018 15:10:02 +0000
Message-ID: <47333.c424383186@nixpkgs.nixlore.dev>
In-Reply-To: <47333@nixpkgs.nixlore.dev>
References: <47333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47333#issuecomment-424383186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47333&attempt_id=42d8abc3-9b0e-4267-8a23-3fa940fc952c)

Attempted: alembic

Partial log (click to expand)
```
copying path '/nix/store/vr6ayqbf655v95dkdyxj38vbq2sqy797-hdf5-1.10.3' from 'https://cache.nixos.org'...
building '/nix/store/yjh1nyjaq5wygpmfalddaz0lssqymaal-source.drv'...
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: Resource temporarily unavailable
builder for '/nix/store/yjh1nyjaq5wygpmfalddaz0lssqymaal-source.drv' failed with exit code 254
cannot build derivation '/nix/store/sk0f9awnasb1g51aqgklz1mqsif28wil-alembic-1.7.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/sk0f9awnasb1g51aqgklz1mqsif28wil-alembic-1.7.9.drv' failed
```
