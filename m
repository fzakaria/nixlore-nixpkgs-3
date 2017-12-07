From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm service: init
Date: Thu, 07 Dec 2017 17:56:39 +0000
Message-ID: <32261.rc155594891@nixpkgs.nixlore.dev>
In-Reply-To: <32261.rc155083458@nixpkgs.nixlore.dev>
References: <32261@nixpkgs.nixlore.dev> <32261.rc155083458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32261#discussion_r155594891
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/osrm.nix b/nixos/modules/services/misc/osrm.nix
> @@ -0,0 +1,85 @@
> [...]
> +    algorithm = mkOption {
> +      type = types.enum [ "CH" "CoreCH" "MLD" ];
> +      default = "MLD";
> +      description = "Algorithm to use for the data. Must be one of CH, CoreCH, MLD";
> +    };
> +
> +    extraConfig = mkOption {
> +      type = types.lines;

Thanks, just changed that.
