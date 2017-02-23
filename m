From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] VIM: module
Date: Thu, 23 Feb 2017 20:43:44 +0000
Message-ID: <23089.rc102813190@nixpkgs.nixlore.dev>
In-Reply-To: <23089.rc102598283@nixpkgs.nixlore.dev>
References: <23089@nixpkgs.nixlore.dev> <23089.rc102598283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23089#discussion_r102813190
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/vim.nix b/nixos/modules/services/editors/vim.nix
> @@ -0,0 +1,33 @@
> [...]
> +      default = false;
> +      example = true;
> +      description = "Set VIM to be the default editor";
> +    };
> +  };
> +
> +    config = mkIf cfg.defaultEditor {
> +      environment.systemPackages = [ pkgs.vimnox ];

Done @LnL7
