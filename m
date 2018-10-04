From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camomile: 0.8.7 -> 1.0.1
Date: Thu, 04 Oct 2018 07:45:44 +0000
Message-ID: <47833.c426918231@nixpkgs.nixlore.dev>
In-Reply-To: <47833@nixpkgs.nixlore.dev>
References: <47833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47833#issuecomment-426918231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47833&attempt_id=0ecacf8d-25dd-428d-bbda-63118f75eef1)

Attempted: ocamlPackages.camomile

Partial log (click to expand)
```
shrinking /nix/store/fnnsg4d84vx7snqkbj9a0jybpln6v7hq-ocaml4.06.1-camomile-1.0.1/lib/ocaml/4.06.1/site-lib/camomile/dyn/camomileLibraryDyn.cmxs
shrinking /nix/store/fnnsg4d84vx7snqkbj9a0jybpln6v7hq-ocaml4.06.1-camomile-1.0.1/lib/ocaml/4.06.1/site-lib/camomile/camomile_yuge.cmxs
shrinking /nix/store/fnnsg4d84vx7snqkbj9a0jybpln6v7hq-ocaml4.06.1-camomile-1.0.1/lib/ocaml/4.06.1/site-lib/camomile/library/camomileLibrary.cmxs
shrinking /nix/store/fnnsg4d84vx7snqkbj9a0jybpln6v7hq-ocaml4.06.1-camomile-1.0.1/lib/ocaml/4.06.1/site-lib/camomile/default_config/camomileDefaultConfig.cmxs
shrinking /nix/store/fnnsg4d84vx7snqkbj9a0jybpln6v7hq-ocaml4.06.1-camomile-1.0.1/lib/ocaml/4.06.1/site-lib/camomile/lib_default/camomileLibraryDefault.cmxs
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fnnsg4d84vx7snqkbj9a0jybpln6v7hq-ocaml4.06.1-camomile-1.0.1/lib
patching script interpreter paths in /nix/store/fnnsg4d84vx7snqkbj9a0jybpln6v7hq-ocaml4.06.1-camomile-1.0.1
checking for references to /build in /nix/store/fnnsg4d84vx7snqkbj9a0jybpln6v7hq-ocaml4.06.1-camomile-1.0.1...
/nix/store/fnnsg4d84vx7snqkbj9a0jybpln6v7hq-ocaml4.06.1-camomile-1.0.1
```
