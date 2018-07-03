From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] Attempt to fix ARG_MAX issue in Haskell
Date: Tue, 03 Jul 2018 18:32:24 +0000
Message-ID: <42928.c402252700@nixpkgs.nixlore.dev>
In-Reply-To: <42928@nixpkgs.nixlore.dev>
References: <42928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42928#issuecomment-402252700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42928&attempt_id=bd380931-98b0-4e77-9e70-07c3147f5587)

Attempted: haskellPackages.ghc

Partial log (click to expand)
```
these paths will be fetched (100.94 MiB download, 1306.19 MiB unpacked):
  /nix/store/jyyai23gkibjyqzj5ixhn2sm9ygvkf5s-ghc-8.2.2-doc
  /nix/store/p372bagly14f82850qkzpjyimvw8ipqy-ghc-8.2.2
copying path '/nix/store/jyyai23gkibjyqzj5ixhn2sm9ygvkf5s-ghc-8.2.2-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/p372bagly14f82850qkzpjyimvw8ipqy-ghc-8.2.2' from 'https://cache.nixos.org'...
/nix/store/p372bagly14f82850qkzpjyimvw8ipqy-ghc-8.2.2
```
