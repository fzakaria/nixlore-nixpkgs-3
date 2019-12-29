From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoipupdate: Init the module
Date: Sun, 29 Dec 2019 23:28:42 +0000
Message-ID: <73767.rc361878773@nixpkgs.nixlore.dev>
In-Reply-To: <73767.rc361041374@nixpkgs.nixlore.dev>
References: <73767@nixpkgs.nixlore.dev> <73767.rc361041374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73767#discussion_r361878773
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    accountID = mkOption {
> +      description = "Account ID of your Maxmind account (or 0 for free GeoLite DBs)";
> +      type = str;
> +      default = "0";
> +    };
> +
> +    licenseKey = mkOption {

Yeah, but their config file format doesn't allow for imports sadly
