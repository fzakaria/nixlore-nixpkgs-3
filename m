From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_flatpak:_1.4.2_=E2=86=92_1.6.1?=
Date: Sat, 08 Feb 2020 15:09:52 +0000
Message-ID: <79416.rc376715160@nixpkgs.nixlore.dev>
In-Reply-To: <79416.patch.a07e870d8509@nixpkgs.nixlore.dev>
References: <79416@nixpkgs.nixlore.dev> <79416.patch.a07e870d8509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79416#discussion_r376715160
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libportal/default.nix b/pkgs/development/libraries/libportal/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkgconfig
> +    gtk-doc
> +    docbook-xsl-nons
> +    docbook_xml_dtd_45

something is up with the docs because I don't see them installed
