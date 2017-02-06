From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add vim-elixir to vim plugins
Date: Mon, 06 Feb 2017 15:41:47 +0000
Message-ID: <22359.rc99612410@nixpkgs.nixlore.dev>
In-Reply-To: <22359.rc99600839@nixpkgs.nixlore.dev>
References: <22359@nixpkgs.nixlore.dev> <22359.rc99600839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22359#discussion_r99612410
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -2049,6 +2049,16 @@ rec {
>  
>    };
>  
> +  vim-elixir = buildVimPluginFrom2Nix {
> +      name = "vim-elixir-2017-02-01";
> +      src = fetchgit {

Because that's how vim generating plugin works. Some plugins have submodules.
