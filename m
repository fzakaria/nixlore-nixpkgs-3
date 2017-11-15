From: "ravloony" <ravloony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] staytus, staytus-module: init at 2017-11-08
Date: Wed, 15 Nov 2017 09:37:51 +0000
Message-ID: <31475.rc151074917@nixpkgs.nixlore.dev>
In-Reply-To: <31475.rc150880235@nixpkgs.nixlore.dev>
References: <31475@nixpkgs.nixlore.dev> <31475.rc150880235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31475#discussion_r151074917
X-GitHub-Login: ravloony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/staytus.nix b/nixos/modules/services/monitoring/staytus.nix
> @@ -0,0 +1,370 @@
> [...]
> +          Enable the staytus service.
> +        '';
> +      };
> +
> +      stateDir = mkOption {
> +        type = types.str;
> +        default = "/var/staytus";
> +        description = "The state directory, logs and plugins are stored here";

Done
