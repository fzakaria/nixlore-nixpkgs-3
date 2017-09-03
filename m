From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim module: allow to set global vimrc
Date: Sun, 03 Sep 2017 14:50:45 +0000
Message-ID: <28925.rc136718537@nixpkgs.nixlore.dev>
In-Reply-To: <28925.patch.b6203c030658@nixpkgs.nixlore.dev>
References: <28925@nixpkgs.nixlore.dev> <28925.patch.b6203c030658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28925#discussion_r136718537
X-GitHub-Login: Mic92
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

this means to set `/etc/vimrc`, vim has to be the default editor?
