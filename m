From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/fancontrol: init
Date: Wed, 25 Sep 2019 15:13:22 +0000
Message-ID: <69398.rc328182750@nixpkgs.nixlore.dev>
In-Reply-To: <69398.rc328090475@nixpkgs.nixlore.dev>
References: <69398@nixpkgs.nixlore.dev> <69398.rc328090475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69398#discussion_r328182750
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
> @@ -0,0 +1,39 @@
> [...]
> +    enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      example = true;
> +      description = "Whether to enable fancontrol (requires a configuration file, see pwmconfig)";
> +    };
> +
> +    configFile = mkOption {

`nixos/modules/services/web-servers/mighttpd2.nix` proved more instructive
