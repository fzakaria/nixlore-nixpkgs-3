From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: init
Date: Thu, 16 Jan 2020 18:14:54 +0000
Message-ID: <77252.rc367573261@nixpkgs.nixlore.dev>
In-Reply-To: <77252.rc367572226@nixpkgs.nixlore.dev>
References: <77252@nixpkgs.nixlore.dev> <77252.rc367572226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77252#discussion_r367573261
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -0,0 +1,46 @@
> [...]
> +      type = types.path;
> +      example = "${pkgs.corerad}/etc/corerad/corerad.toml";
> +      description = "Path to CoreRAD TOML configuration file.";
> +    };
> +
> +    package = mkOption {
> +      default = pkgs.corerad;
> +      defaultText = "pkgs.corerad";

Updated.
