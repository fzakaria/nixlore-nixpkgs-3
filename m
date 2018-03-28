From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hans: init
Date: Wed, 28 Mar 2018 06:14:49 +0000
Message-ID: <36734.rc177646892@nixpkgs.nixlore.dev>
In-Reply-To: <36734.rc177644072@nixpkgs.nixlore.dev>
References: <36734@nixpkgs.nixlore.dev> <36734.rc177644072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36734#discussion_r177646892
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
> @@ -0,0 +1,147 @@
> [...]
> +          example = "198.51.100.0";
> +        };
> +
> +        systemPings = mkOption {
> +          type = types.bool;
> +          default = false;
> +          description = "Respond to ordinary pings";
> +        };

@fpletz Renamed. This is pure hans option https://github.com/albertzak/hanstunnel#cant-connect
