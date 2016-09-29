From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add user target support
Date: Thu, 29 Sep 2016 07:48:51 +0000
Message-ID: <19069.rc81081279@nixpkgs.nixlore.dev>
In-Reply-To: <19069.rc81077596@nixpkgs.nixlore.dev>
References: <19069@nixpkgs.nixlore.dev> <19069.rc81077596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19069#discussion_r81081279
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
> @@ -77,6 +77,24 @@ in rec {
>        description = "Description of this unit used in systemd messages and progress indicators.";
>      };
>  
> +    documentation = mkOption {
> +      default = "";
> +      type = types.str;
> +      description = "A space-separated list of URIs referencing documentation for this unit or its configuration.";

Good idea, done.
