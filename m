From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quorum: init
Date: Thu, 26 Mar 2020 12:52:51 +0000
Message-ID: <83309.rc398547594@nixpkgs.nixlore.dev>
In-Reply-To: <83309.rc398082192@nixpkgs.nixlore.dev>
References: <83309@nixpkgs.nixlore.dev> <83309.rc398082192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83309#discussion_r398547594
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quorum.nix b/nixos/modules/services/networking/quorum.nix
> @@ -0,0 +1,202 @@
> [...]
> +    services.quorum = {
> +      enable = mkEnableOption "Bitcoin daemon";
> +
> +      dataDir = mkOption {
> +        type = types.path;
> +        default = "/var/lib/quorum";
> +        description = "The data directory for quorum.";
> +      };

I will just remove it then.
