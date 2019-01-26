From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sat, 26 Jan 2019 12:38:57 +0000
Message-ID: <47764.rc251198246@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc251182326@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc251182326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r251198246
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
> @@ -0,0 +1,154 @@
> [...]
> +        description =
> +        ''
> +          A list of languages provided by the layout.
> +          (Use ISO 639-2 codes, for example: "eng" for english)
> +        '';
> +      };
> +
> +      filepath = mkOption {

Ok, sure.
