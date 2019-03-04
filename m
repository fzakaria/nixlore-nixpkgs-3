From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Mon, 04 Mar 2019 21:30:08 +0000
Message-ID: <47764.rc262251196@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc261425031@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc261425031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r262251196
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
> @@ -0,0 +1,156 @@
> [...]
> +          (Use ISO 639-2 codes, for example: "eng" for english)
> +        '';
> +      };
> +
> +      layoutFile = mkOption {
> +        type = types.path;
> +        description = "The path to the layout file.";
> +      };

I agree. Including other sections shouldn't be much different, I'll give it a try.
Anyway, I updated the description: better?
