From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaru-theme: init at 19.10.2
Date: Wed, 18 Sep 2019 04:37:18 +0000
Message-ID: <68302.rc325479151@nixpkgs.nixlore.dev>
In-Reply-To: <68302.rc325303375@nixpkgs.nixlore.dev>
References: <68302@nixpkgs.nixlore.dev> <68302.rc325303375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68302#discussion_r325479151
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/yaru/default.nix b/pkgs/data/themes/yaru/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, meson, sassc, pkg-config, glib, ninja,
> +  python3, gtk3, gnome3, gtk-engine-murrine }:
> +
> +stdenv.mkDerivation rec {
> +  name = "yaru-${version}";

Woah, TIL!
