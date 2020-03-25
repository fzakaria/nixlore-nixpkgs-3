From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quorum: init
Date: Wed, 25 Mar 2020 19:20:11 +0000
Message-ID: <83309.rc398109698@nixpkgs.nixlore.dev>
In-Reply-To: <83309.rc398069338@nixpkgs.nixlore.dev>
References: <83309@nixpkgs.nixlore.dev> <83309.rc398069338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83309#discussion_r398109698
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quorum.nix b/nixos/modules/services/networking/quorum.nix
> @@ -0,0 +1,202 @@
> [...]
> +      privateconfig = mkOption {
> +        type = types.str;
> +        default = "ignore";
> +        description = "Configuration of privacy transaction manager.";
> +      };
> +
> +      syncmode = mkOption {
> +        type = types.str;

Great suggestion.
