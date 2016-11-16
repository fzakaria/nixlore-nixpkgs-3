From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-plugins/deoplete-go: init at 2016-11-12
Date: Wed, 16 Nov 2016 22:51:08 +0000
Message-ID: <20483.rc88349967@nixpkgs.nixlore.dev>
In-Reply-To: <20483.patch.da239706605c@nixpkgs.nixlore.dev>
References: <20483@nixpkgs.nixlore.dev> <20483.patch.da239706605c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20483#discussion_r88349967
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -1493,6 +1494,24 @@ rec {
>  
>    };
>  
> +  deoplete-go = buildVimPluginFrom2Nix { # created by nix#NixDerivation
> +    name = "deoplete-go-2016-11-12";
> +    src = fetchgit {
> +      url = "git://github.com/zchee/deoplete-go";

Please use `https` here because of transport encryption and stupid corporate proxies.
