From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: init at 0.4.0
Date: Thu, 31 Jan 2019 19:48:06 +0000
Message-ID: <54627.rc252814393@nixpkgs.nixlore.dev>
In-Reply-To: <54627.patch.b76e608ecc24@nixpkgs.nixlore.dev>
References: <54627@nixpkgs.nixlore.dev> <54627.patch.b76e608ecc24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54627#discussion_r252814393
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  traySupport  ? true,  libdbusmenu-gtk3, 
> +  pulseSupport ? false, libpulseaudio,
> +  nlSupport    ? true,  libnl,
> +  swaySupport  ? false, sway-beta
> +}:
> +  stdenv.mkDerivation rec {
> +    name = "waybar-${version}";
> +    version = "0.3.0";

```suggestion
    version = "0.3.0";

```
