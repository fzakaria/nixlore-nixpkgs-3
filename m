From: "instantepiphany" <instantepiphany@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add typescript-vim, tsuquyomi
Date: Mon, 16 Jan 2017 00:24:25 +0000
Message-ID: <21904.rc96152283@nixpkgs.nixlore.dev>
In-Reply-To: <21904.rc96137222@nixpkgs.nixlore.dev>
References: <21904@nixpkgs.nixlore.dev> <21904.rc96137222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21904#discussion_r96152283
X-GitHub-Login: instantepiphany
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -1752,6 +1763,17 @@ rec {
>  
>    };
>  
> +  tsuquyomi = buildVimPluginFrom2Nix { # created by nix#NixDerivation
> +    name = "tsuquyomi-2017-01-02";
> +    src = fetchgit {
> +      url = "git://github.com/Quramy/tsuquyomi";

Yes, do I just put vim plugin dependencies in here or packages like node?
