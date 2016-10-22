From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oblogout: init at 0.2
Date: Sat, 22 Oct 2016 07:06:03 +0000
Message-ID: <19667.rc84571805@nixpkgs.nixlore.dev>
In-Reply-To: <19667.patch.31327adc7583@nixpkgs.nixlore.dev>
References: <19667@nixpkgs.nixlore.dev> <19667.patch.31327adc7583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19667#discussion_r84571805
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/oblogout.nix b/nixos/modules/programs/oblogout.nix
> @@ -0,0 +1,195 @@
> [...]
> +        default = "gdm-control --switch-user";
> +        description = ''
> +        '';
> +      };
> +
> +      csafesuspend = mkOption {
> +        type = types.str;
> +        default = "safesuspend";

where is `safesuspend` coming from?
