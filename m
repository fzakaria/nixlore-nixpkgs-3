From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sat, 26 Jan 2019 12:47:37 +0000
Message-ID: <47764.rc251198417@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc251182586@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc251182586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r251198417
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
> @@ -0,0 +1,154 @@
> [...]
> +          A list of languages provided by the layout.
> +          (Use ISO 639-2 codes, for example: "eng" for english)
> +        '';
> +      };
> +
> +      filepath = mkOption {
> +        type = types.path;
> +        description = "The path to the layout file.";

I linked the official documentation in the description of `extraLayouts`. I'm adding this as well as it provides more examples.
