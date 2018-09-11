From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: Fix update.py, add/update plugins
Date: Tue, 11 Sep 2018 22:47:26 +0000
Message-ID: <46496.rc216848203@nixpkgs.nixlore.dev>
In-Reply-To: <46496.patch.8f4c5c72accb@nixpkgs.nixlore.dev>
References: <46496@nixpkgs.nixlore.dev> <46496.patch.8f4c5c72accb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46496#discussion_r216848203
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -182,8 +182,8 @@
>      };
>    };
>  
> -  Colour-Sampler-Pack = buildVimPluginFrom2Nix {
> -    name = "Colour-Sampler-Pack-2012-11-30";
> +  colorsamplerpack = buildVimPluginFrom2Nix {

and this one.
