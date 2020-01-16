From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: init
Date: Thu, 16 Jan 2020 18:14:49 +0000
Message-ID: <77252.rc367573232@nixpkgs.nixlore.dev>
In-Reply-To: <77252.rc367571988@nixpkgs.nixlore.dev>
References: <77252@nixpkgs.nixlore.dev> <77252.rc367571988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77252#discussion_r367573232
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  options.services.corerad = {
> +    enable = mkEnableOption "CoreRAD IPv6 NDP RA daemon";
> +
> +    configFile = mkOption {
> +      type = types.path;
> +      example = "${pkgs.corerad}/etc/corerad/corerad.toml";

Thanks for the quick review. Updated.
