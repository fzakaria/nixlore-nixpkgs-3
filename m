From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Fri, 07 Jun 2019 22:34:27 +0000
Message-ID: <62744.rc291773140@nixpkgs.nixlore.dev>
In-Reply-To: <62744.rc291760935@nixpkgs.nixlore.dev>
References: <62744@nixpkgs.nixlore.dev> <62744.rc291760935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744#discussion_r291773140
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-discord.nix b/nixos/modules/services/misc/matrix-appservice-discord.nix
> @@ -0,0 +1,118 @@
> [...]
> +          File containing environment variables to be passed to the matrix-appservice-discord service,
> +          in which secret tokens can be specified securely.
> +        '';
> +      };
> +
> +      homeserverService = mkOption {
> +        type = types.string;
> +        default = "matrix-synapse.service";

Fixed.
