From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djview: adopt, upd {descriptions, to qt5}, add features
Date: Thu, 19 Sep 2019 11:48:07 +0000
Message-ID: <69061.rc326130315@nixpkgs.nixlore.dev>
In-Reply-To: <69061.rc325990844@nixpkgs.nixlore.dev>
References: <69061@nixpkgs.nixlore.dev> <69061.rc325990844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69061#discussion_r326130315
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/djview/default.nix b/pkgs/applications/graphics/djview/default.nix
> @@ -13,18 +13,47 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pkgconfig ];
>  
> -  buildInputs = [ djvulibre qt4 xorg.libXt libtiff ]
> +  buildInputs = [ djvulibre qtbase qttools xorg.libXt libtiff ]

Thank you.
Done.
