From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Vim plugins
Date: Tue, 21 May 2019 12:24:17 +0000
Message-ID: <61796.rc285995973@nixpkgs.nixlore.dev>
In-Reply-To: <61796.rc285984738@nixpkgs.nixlore.dev>
References: <61796@nixpkgs.nixlore.dev> <61796.rc285984738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61796#discussion_r285995973
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -108,6 +109,22 @@ self: super: {
>      '';
>    });
>  
> +
> +  coc-nvim = let
> +    version = "v0.0.67";

I will move the `v` around then xD
