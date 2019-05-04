From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Sat, 04 May 2019 14:24:28 +0000
Message-ID: <60198.rc280983470@nixpkgs.nixlore.dev>
In-Reply-To: <60198.patch.06fad89bd606@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.patch.06fad89bd606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r280983470
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcab/default.nix b/pkgs/development/libraries/gcab/default.nix
> @@ -22,10 +22,17 @@ stdenv.mkDerivation rec {
> [...]
> +      versionPolicy = "none";
> +    };
> +  };
> +
>    meta = with stdenv.lib; {
>      platforms = platforms.linux;
>      license = licenses.lgpl21;
> +    homepage = "https://github.com/GNOME/gcab";

https://wiki.gnome.org/msitools
