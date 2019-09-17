From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaru-theme: init at 19.10.2
Date: Tue, 17 Sep 2019 17:52:15 +0000
Message-ID: <68302.rc325304144@nixpkgs.nixlore.dev>
In-Reply-To: <68302.patch.817e74524f55@nixpkgs.nixlore.dev>
References: <68302@nixpkgs.nixlore.dev> <68302.patch.817e74524f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68302#discussion_r325304144
X-GitHub-Login: worldofpeace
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
> +  version = "19.10.1";

needs update https://github.com/ubuntu/yaru/releases/tag/19.10.2
