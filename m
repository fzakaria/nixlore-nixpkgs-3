From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] framework-settings: add LRFLEW and nolith as maintainers
Date: Tue, 15 Dec 2026 14:10:21 +0000
Message-ID: <588455.rc4930729650@nixpkgs.nixlore.dev>
In-Reply-To: <588455.patch.2d43f0cf43fc@nixpkgs.nixlore.dev>
References: <588455@nixpkgs.nixlore.dev> <588455.patch.2d43f0cf43fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588455#discussion_r4930729650
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215141021.zm_RIKuWI7u85VfN4hRCUEsUIb70hxBic5TCCUKAseM@z>

> diff --git a/pkgs/by-name/fr/framework-settings/package.nix b/pkgs/by-name/fr/framework-settings/package.nix
> @@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Framework Laptop settings GUI, KDE module, and system service";
>      homepage = "https://github.com/flamingspaz/framework-settings";
>      license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ LRFLEW ];

@LRFLEW if you want I can help with this as I now own a framework laptop, and I am using this piece of software.

I am already in the maintainer list as `nolith`.
