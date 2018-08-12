From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undervolt: init at 0.2.8
Date: Sun, 12 Aug 2018 04:12:15 +0000
Message-ID: <44919.rc209442691@nixpkgs.nixlore.dev>
In-Reply-To: <44919.rc209441775@nixpkgs.nixlore.dev>
References: <44919@nixpkgs.nixlore.dev> <44919.rc209441775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44919#discussion_r209442691
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -0,0 +1,92 @@
> [...]
> +      type = types.package;
> +      default = pkgs.undervolt;
> +      defaultText = "pkgs.undervolt";
> +      description = ''
> +        undervolt derivation to use.
> +      '';
> +    };
> +

Good idea! I've added temp support and tested that it works on my NixOS machine
