From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openarena: add module and test
Date: Fri, 25 Oct 2019 13:59:00 +0000
Message-ID: <71789.rc339066699@nixpkgs.nixlore.dev>
In-Reply-To: <71789.rc339027085@nixpkgs.nixlore.dev>
References: <71789@nixpkgs.nixlore.dev> <71789.rc339027085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71789#discussion_r339066699
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/openarena.nix b/nixos/modules/services/games/openarena.nix
> @@ -0,0 +1,60 @@
> [...]
> +        ];
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = with pkgs; [
> +      openarena

Done. TIL that isn't required.
