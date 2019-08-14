From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.delimitMate: init at 2017-06-18
Date: Wed, 14 Aug 2019 01:08:57 +0000
Message-ID: <66553.rc313671407@nixpkgs.nixlore.dev>
In-Reply-To: <66553.rc313259366@nixpkgs.nixlore.dev>
References: <66553@nixpkgs.nixlore.dev> <66553.rc313259366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66553#discussion_r313671407
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -764,6 +764,17 @@ let
>      };
>    };
>  
> +  delimitMate = buildVimPluginFrom2Nix {

thanks, got it done
