From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-enso-os-greeter: init at 0.2.1
Date: Sun, 12 Aug 2018 12:37:30 +0000
Message-ID: <44920.rc209453747@nixpkgs.nixlore.dev>
In-Reply-To: <44920.rc209447193@nixpkgs.nixlore.dev>
References: <44920@nixpkgs.nixlore.dev> <44920.rc209447193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44920#discussion_r209453747
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix
> @@ -0,0 +1,167 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to enable enso-os-greeter as the lightdm greeter
> +        '';
> +      };
> +
> +      wallpaper = mkOption {

Oh, yeah it is.
