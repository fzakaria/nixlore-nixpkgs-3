From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.9.0 -> 2.0.0
Date: Fri, 19 Oct 2018 12:03:10 +0000
Message-ID: <48703.c431340298@nixpkgs.nixlore.dev>
In-Reply-To: <48703@nixpkgs.nixlore.dev>
References: <48703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48703#issuecomment-431340298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48703&attempt_id=86b49425-638e-4bdd-b584-493336a876c1)

Attempted: harfbuzz

Partial log (click to expand)
```
/nix/store/8qai18dv0nqyw6s61g9p91n8684rnlg8-stdenv-darwin/setup: fork: Resource temporarily unavailable
/nix/store/8qai18dv0nqyw6s61g9p91n8684rnlg8-stdenv-darwin/setup: fork: Resource temporarily unavailable
/nix/store/8qai18dv0nqyw6s61g9p91n8684rnlg8-stdenv-darwin/setup: fork: Resource temporarily unavailable
builder for '/nix/store/0782dybi3wk39b41j447mpc2cdfxh9ni-curl-7.61.1.drv' failed with exit code 254
builder for '/nix/store/y42vm6fljsza56zd513j42zgva9rqj6v-glib-2.56.0.drv' failed with exit code 254
cannot build derivation '/nix/store/nmp8rdzxfjaww1l8zflj15k77277ici5-cairo-1.15.14.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rgx4fzd3mbv8kvaa9jhbf301pidwx10d-harfbuzz-2.0.0.tar.bz2.drv': 1 dependencies couldn't be built
builder for '/nix/store/q4nssa50p0c13v5xw8wkjs8c272hgz9m-graphite2-1.3.6.drv' failed with exit code 254
cannot build derivation '/nix/store/p7rcvh5dgmdy73wfj9iqjjr18xb0a70a-harfbuzz-2.0.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/p7rcvh5dgmdy73wfj9iqjjr18xb0a70a-harfbuzz-2.0.0.drv' failed
```
