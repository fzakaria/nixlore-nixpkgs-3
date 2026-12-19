From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dux-edit: init at 2.2.1
Date: Sat, 19 Dec 2026 19:24:32 +0000
Message-ID: <604582.rc4989557141@nixpkgs.nixlore.dev>
In-Reply-To: <604582.rc4988878803@nixpkgs.nixlore.dev>
References: <604582@nixpkgs.nixlore.dev> <604582.rc4988878803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604582#discussion_r4989557141
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dux-edit.nix b/nixos/modules/programs/dux-edit.nix
> @@ -0,0 +1,33 @@
> [...]
> +    security.polkit = {
> +      enable = lib.mkDefault true;
> +      enablePkexecWrapper = lib.mkDefault true;
> +    };
> +  };
> +
> +  meta.teams = [ lib.teams.duxlabs ];
> +}

I have changed the module to be only for plugins now instead.
