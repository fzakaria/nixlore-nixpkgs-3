From: "paluh" <paluh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purescript fail to build on darwin
Date: Mon, 17 Sep 2018 07:11:58 +0000
Message-ID: <42833.c421910638@nixpkgs.nixlore.dev>
In-Reply-To: <42833@nixpkgs.nixlore.dev>
References: <42833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42833#issuecomment-421910638
X-GitHub-Login: paluh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer (Sorry for bothering you directly),

do you have any suggestions how to fix `base >=4.2 && <4.11` compilation error described above by @yogsototh. I'm new to haskell packaging in NixOS and I'm not sure why this package build fails even when it uses `doJailbreak`:

https://github.com/NixOS/nixpkgs/blob/ee6ecb0eafd65637140c898ae563a2d2c0f530d2/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix#L86
