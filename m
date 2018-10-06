From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: skip building the website
Date: Sat, 06 Oct 2018 19:40:32 +0000
Message-ID: <47981.c427600955@nixpkgs.nixlore.dev>
In-Reply-To: <47981@nixpkgs.nixlore.dev>
References: <47981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47981#issuecomment-427600955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47981&attempt_id=2d22c6c1-266e-415f-bc94-13d898517880)

Attempted: jsonnet

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3ncdpairh9cyxsvh8mhnbnvxgrpm3j11-jsonnet-0.11.2
shrinking /nix/store/3ncdpairh9cyxsvh8mhnbnvxgrpm3j11-jsonnet-0.11.2/bin/jsonnet
shrinking /nix/store/3ncdpairh9cyxsvh8mhnbnvxgrpm3j11-jsonnet-0.11.2/lib/libjsonnet.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3ncdpairh9cyxsvh8mhnbnvxgrpm3j11-jsonnet-0.11.2/lib  /nix/store/3ncdpairh9cyxsvh8mhnbnvxgrpm3j11-jsonnet-0.11.2/bin
patching script interpreter paths in /nix/store/3ncdpairh9cyxsvh8mhnbnvxgrpm3j11-jsonnet-0.11.2
checking for references to /build in /nix/store/3ncdpairh9cyxsvh8mhnbnvxgrpm3j11-jsonnet-0.11.2...
/nix/store/3ncdpairh9cyxsvh8mhnbnvxgrpm3j11-jsonnet-0.11.2
```
