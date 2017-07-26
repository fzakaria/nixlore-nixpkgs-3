From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error using ghc821 in nix shell
Date: Wed, 26 Jul 2017 15:09:33 +0000
Message-ID: <27652.c318083458@nixpkgs.nixlore.dev>
In-Reply-To: <27652@nixpkgs.nixlore.dev>
References: <27652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27652#issuecomment-318083458
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works with the same nixpkgs checkout:
```
nix-shell -I ~/p/nixpkgs -p haskell.packages.ghc801.ghc
```
