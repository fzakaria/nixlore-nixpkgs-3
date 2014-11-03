From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal builder and ghcWithPackages can't be mixed
Date: Mon, 03 Nov 2014 17:08:07 +0000
Message-ID: <4560.c61511345@nixpkgs.nixlore.dev>
In-Reply-To: <4560@nixpkgs.nixlore.dev>
References: <4560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4560#issuecomment-61511345
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that if we use `NIX_GHC` and `NIX_GHC_LIBDIR` then the wrapping behaves fine. See `yi-custom.nix` for example.
