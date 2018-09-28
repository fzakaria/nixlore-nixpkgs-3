From: "Taneb" <Taneb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.generic-lens: dontCheck
Date: Fri, 28 Sep 2018 08:43:27 +0000
Message-ID: <47424.rc221180984@nixpkgs.nixlore.dev>
In-Reply-To: <47424.rc221051498@nixpkgs.nixlore.dev>
References: <47424@nixpkgs.nixlore.dev> <47424.rc221051498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47424#discussion_r221180984
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1150,4 +1150,7 @@ self: super: {
>      };
>    };
>  
> +  # https://github.com/kcsongor/generic-lens/pull/60
> +  generic-lens = dontCheck super.generic-lens;
> +

Done
