From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.ansible-vim: init at 2.0
Date: Thu, 03 Jan 2019 22:43:17 +0000
Message-ID: <53355.rc245157458@nixpkgs.nixlore.dev>
In-Reply-To: <53355.patch.1d4150959970@nixpkgs.nixlore.dev>
References: <53355@nixpkgs.nixlore.dev> <53355.patch.1d4150959970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53355#discussion_r245157458
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -81,6 +81,17 @@ let
>      };
>    };
>  
> +  ansible-vim = buildVimPluginFrom2Nix {

you should also commit your updated https://github.com/NixOS/nixpkgs/blob/41e373204912ba6d0b980212fbf1657ffbd321c0/pkgs/misc/vim-plugins/vim-plugin-names file
