From: "feijoas" <feijoas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chili sddm theme
Date: Fri, 05 Apr 2019 16:21:40 +0000
Message-ID: <59016.rc272657485@nixpkgs.nixlore.dev>
In-Reply-To: <59016.rc272651791@nixpkgs.nixlore.dev>
References: <59016@nixpkgs.nixlore.dev> <59016.rc272651791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59016#discussion_r272657485
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/sddm/chili/default.nix b/pkgs/misc/themes/sddm/chili/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, qtbase, qtquickcontrols, qtgraphicaleffects }:
> +
> +/*
> +  This derivation installs the chili theme. Use
> +    `services.xserverdisplayManager.sddm.theme = "chili";`
> +  to enable the theme.

Certainly. There is an example for lightdm greeters in nixpkgs.
