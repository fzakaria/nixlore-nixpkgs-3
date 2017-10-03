From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Update Boost to 1.65 and make it default
Date: Tue, 03 Oct 2017 00:10:19 +0000
Message-ID: <29814.rc142286783@nixpkgs.nixlore.dev>
In-Reply-To: <29814.rc141998077@nixpkgs.nixlore.dev>
References: <29814@nixpkgs.nixlore.dev> <29814.rc141998077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29814#discussion_r142286783
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -1,20 +1,20 @@
> [...]
>    ginVer = "1.5";
>    gwtVer = "2.7.0";
>  in
>  stdenv.mkDerivation rec {
>    name = "RStudio-${version}";
>  
> -  buildInputs = [ cmake boost163 zlib openssl R qt5.full qt5.qtwebkit qt5.qtwebchannel libuuid unzip ant jdk makeWrapper pandoc ];
> +  buildInputs = [ cmake boost zlib openssl R qt5.full qt5.qtwebkit qt5.qtwebchannel libuuid unzip ant jdk makeWrapper pandoc ];

Good idea, done.
