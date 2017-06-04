From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcursor themes: added the comix, flatbed, gruppled, polar and premium xcursor themes
Date: Sun, 04 Jun 2017 10:09:54 +0000
Message-ID: <26365.rc120006110@nixpkgs.nixlore.dev>
In-Reply-To: <26365.patch.392904e9e160@nixpkgs.nixlore.dev>
References: <26365@nixpkgs.nixlore.dev> <26365.patch.392904e9e160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26365#discussion_r120006110
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/polar-xcursor-theme/default.nix b/pkgs/data/icons/polar-xcursor-theme/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "${package-name}-${version}";
> +  package-name = "polar-xcursor-theme";
> +  version = "1.4";
> +
> +  src = fetchurl {
> +    url = "https://dl.opendesktop.org/api/files/download/id/1460735356/27913-PolarCursorThemes.tar.bz2";

The hash of this theme changed to `167m2q6fb1warzwr836jbhjdiddhzhnzskhd4kmhgxc9ii97rmq3`.
Is there a more stable url?
