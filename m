From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vim-plugins: updates, add few plugins I use, colorschemes
Date: Thu, 19 Jul 2018 20:49:25 +0000
Message-ID: <43822.rc203866747@nixpkgs.nixlore.dev>
In-Reply-To: <43822.patch.7e9be731384a@nixpkgs.nixlore.dev>
References: <43822@nixpkgs.nixlore.dev> <43822.patch.7e9be731384a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43822#discussion_r203866747
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -192,11 +193,11 @@ let
>    };
>  
>    vim-nix = buildVimPluginFrom2Nix { # created by nix#NixDerivation
> -    name = "vim-nix-2018-04-24";
> +    name = "vim-nix-2018-07-01";

I made some changes to the indentation handling, let me know if you notice issues.
