From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] xandikos: init at 0.0.6
Date: Wed, 01 Nov 2017 19:23:43 +0000
Message-ID: <31096.rc148358893@nixpkgs.nixlore.dev>
In-Reply-To: <31096.patch.810ec8e00809@nixpkgs.nixlore.dev>
References: <31096@nixpkgs.nixlore.dev> <31096.patch.810ec8e00809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31096#discussion_r148358893
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xandikos.nix b/nixos/modules/services/networking/xandikos.nix
> @@ -0,0 +1,123 @@
> [...]
> +    };
> +
> +    services.xandikos.routeprefix = mkOption {
> +      type = types.string;
> +      default = "/";
> +      description = ''
> +        Path to Xandikos.
> +        (useful when Xandikos is behind a reverse proxy)

No need for parentheses.
