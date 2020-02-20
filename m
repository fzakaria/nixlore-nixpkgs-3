From: "mothsART" <mothsART@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawing: init at 0.4.10
Date: Thu, 20 Feb 2020 00:11:28 +0000
Message-ID: <79876.rc381620389@nixpkgs.nixlore.dev>
In-Reply-To: <79876.rc379947057@nixpkgs.nixlore.dev>
References: <79876@nixpkgs.nixlore.dev> <79876.rc379947057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79876#discussion_r381620389
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawing/default.nix b/pkgs/applications/graphics/drawing/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +, gtk3
> +, wrapGAppsHook
> +, gettext
> +, glib
> +, python3Packages
> +}:
> +
> +stdenv.mkDerivation rec {

derivation replaced
