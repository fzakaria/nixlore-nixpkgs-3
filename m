From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 8.8.1 haskell package set refers to undefined variables
Date: Mon, 16 Sep 2019 12:51:10 +0000
Message-ID: <68879.c531762919@nixpkgs.nixlore.dev>
In-Reply-To: <68879@nixpkgs.nixlore.dev>
References: <68879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68879#issuecomment-531762919
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the correct solution here is just to remove the following line:

https://github.com/NixOS/nixpkgs/blob/054f01ee1ba7ea86f8442b7dcc9d99b8aece5427/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix#L77
