From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim module: allow to set global vimrc
Date: Sat, 16 Sep 2017 04:06:17 +0000
Message-ID: <28925.rc139277640@nixpkgs.nixlore.dev>
In-Reply-To: <28925.rc136718537@nixpkgs.nixlore.dev>
References: <28925@nixpkgs.nixlore.dev> <28925.rc136718537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28925#discussion_r139277640
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
> @@ -12,12 +12,25 @@ in {
> [...]
> +      default = "";
> +      description = ''
> +        Global vimrc configuration
>        '';
>      };
>    };
>  
>    config = mkIf cfg.defaultEditor {

Good point, will fix that.
