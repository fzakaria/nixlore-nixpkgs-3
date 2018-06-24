From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cppo: 1.5.0 -> 1.6.4
Date: Sun, 24 Jun 2018 22:47:32 +0000
Message-ID: <42342.c399794562@nixpkgs.nixlore.dev>
In-Reply-To: <42342@nixpkgs.nixlore.dev>
References: <42342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42342#issuecomment-399794562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42342&attempt_id=93777a66-b6a9-4244-b6ef-59d735274d72)

Attempted: ocamlPackages.cppo

Partial log (click to expand)
```
Use String.capitalize_ascii instead.
installing
Processing file cppo.install as cppo.
Processing file cppo_ocamlbuild.install as cppo_ocamlbuild.
post-installation fixup
moving /nix/store/ndwjij6xbkfkp8hvgny92dvvmjmmjmg9-cppo-1.6.4/doc to /nix/store/ndwjij6xbkfkp8hvgny92dvvmjmmjmg9-cppo-1.6.4/share/doc
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ndwjij6xbkfkp8hvgny92dvvmjmmjmg9-cppo-1.6.4/lib  /nix/store/ndwjij6xbkfkp8hvgny92dvvmjmmjmg9-cppo-1.6.4/bin
patching script interpreter paths in /nix/store/ndwjij6xbkfkp8hvgny92dvvmjmmjmg9-cppo-1.6.4
/nix/store/ndwjij6xbkfkp8hvgny92dvvmjmmjmg9-cppo-1.6.4
```
