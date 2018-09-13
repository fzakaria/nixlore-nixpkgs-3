From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Thu, 13 Sep 2018 16:50:42 +0000
Message-ID: <46607.rc217458191@nixpkgs.nixlore.dev>
In-Reply-To: <46607.rc217419994@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev> <46607.rc217419994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#discussion_r217458191
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sickbeard.nix b/nixos/modules/services/networking/sickbeard.nix
> @@ -0,0 +1,79 @@
> [...]
> +          as an alternative to SickBeard
> +        '';
> +      };
> +      dataDir = mkOption {
> +        default = "/var/lib/sickbeard";
> +        description = "Path where to store data files.";
> +      };
> +      configFile = mkOption {

Good to know, thanks!
