From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Fri, 17 Apr 2020 16:54:47 +0000
Message-ID: <70754.rc410349273@nixpkgs.nixlore.dev>
In-Reply-To: <70754.rc410044852@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.rc410044852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r410349273
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/accounts-qt/default.nix b/pkgs/development/libraries/accounts-qt/default.nix
> @@ -12,15 +12,20 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ glib libaccounts-glib qtbase ];
> -  nativeBuildInputs = [ doxygen pkgconfig qmake ];
> +  nativeBuildInputs = [ doxygen pkgconfig qmake graphviz ];
>  
> -  preConfigure = ''
> -    qmakeFlags="$qmakeFlags LIBDIR=$out/lib CMAKE_CONFIG_PATH=$out/lib/cmake"
> -  '';
> +#  preConfigure = ''

Ok, thank you.
