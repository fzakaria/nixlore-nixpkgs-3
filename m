From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.delimitMate: init at 2017-06-18
Date: Tue, 13 Aug 2019 07:46:40 +0000
Message-ID: <66553.rc313259366@nixpkgs.nixlore.dev>
In-Reply-To: <66553.patch.bd968b4facda@nixpkgs.nixlore.dev>
References: <66553@nixpkgs.nixlore.dev> <66553.patch.bd968b4facda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66553#discussion_r313259366
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -764,6 +764,17 @@ let
>      };
>    };
>  
> +  delimitMate = buildVimPluginFrom2Nix {

You also need to add this package to vim-plugin-names in the same directory.
