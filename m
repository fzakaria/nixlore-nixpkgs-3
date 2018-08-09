From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Thu, 09 Aug 2018 22:24:35 +0000
Message-ID: <43865.rc209097661@nixpkgs.nixlore.dev>
In-Reply-To: <43865.rc209096802@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev> <43865.rc209096802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#discussion_r209097661
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/futhark/unwrapped.nix b/pkgs/development/compilers/futhark/unwrapped.nix
> @@ -0,0 +1,55 @@
> +# Generated using `cabal2nix --hpack .`, then replace src

I guess it's a bit on the short side, but I think anybody knowing how to use cabal2nix will know what it means
