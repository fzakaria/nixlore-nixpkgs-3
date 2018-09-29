From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wine: 3.0.2 -> 3.0.3, 3.17 -> 3.18
Date: Sat, 29 Sep 2018 05:49:17 +0000
Message-ID: <46738.c425618411@nixpkgs.nixlore.dev>
In-Reply-To: <46738@nixpkgs.nixlore.dev>
References: <46738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46738#issuecomment-425618411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46738&attempt_id=3fb68632-85f1-4d99-97bd-a0fdaeced960)

Attempted: wine, winetricks

Partial log (click to expand)
```
copying path '/nix/store/nf09xw7dabk9rn4dvmagcfb3qfk7wjqm-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/1fscfhi7dprvjsp25nzaq20cndrvyf5z-mesa-noglu-18.1.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vnh6gwarr4xjvcn2xn2cs3cjaxbn38ha-mesa-noglu-18.1.7-osmesa' from 'https://cache.nixos.org'...
copying path '/nix/store/9q80il62q0i6jp9l5zjj0hfxzz90cqk1-libGL-1.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bd8k4cg5gjzh3fiqbzmmngd8gxjxg38d-cairo-1.15.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/37m47bmb4nd2p49sqdcabfwym25dnf24-glu-9.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gfkqy8sjpb9fx4fmnylj3jly2r17xavw-libGLU-combined' from 'https://cache.nixos.org'...
copying path '/nix/store/c1vi21kywf2n6691vlmivp3rrd24z1d0-pango-1.42.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/k8sy18xzbayfk4dlk7b99gdbr258lbyj-gtk+3-3.22.30-dev' from 'https://cache.nixos.org'...
error: a 'i686-linux' is required to build '/nix/store/42sjq3pa6qlndbfx2xg8wqgl2bgf000p-wine-3.0.3.drv', but I am a 'aarch64-linux'
```
