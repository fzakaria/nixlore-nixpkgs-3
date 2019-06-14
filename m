From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Fri, 14 Jun 2019 08:15:30 +0000
Message-ID: <60151.rc293703465@nixpkgs.nixlore.dev>
In-Reply-To: <60151.rc291404577@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev> <60151.rc291404577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#discussion_r293703465
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,58 @@
> [...]
> +        '';
> +        Restart = "on-failure";
> +      };
> +    };
> +
> +    services.matrix-synapse.app_service_config_files = [ "${configFile}/registration.yaml" ];
> +
> +  };

I never view a module with a maintainers ... OK I'll do it
