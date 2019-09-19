From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djview: adopt, upd {descriptions, to qt5}, add features
Date: Thu, 19 Sep 2019 05:27:07 +0000
Message-ID: <69061.rc325993806@nixpkgs.nixlore.dev>
In-Reply-To: <69061.patch.cc7952401a33@nixpkgs.nixlore.dev>
References: <69061@nixpkgs.nixlore.dev> <69061.patch.cc7952401a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69061#discussion_r325993806
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/djview/default.nix b/pkgs/applications/graphics/djview/default.nix
> @@ -13,18 +13,47 @@ stdenv.mkDerivation rec {
> [...]
> +
>    passthru = {
>      mozillaPlugin = "/lib/mozilla/plugins";
>    };
>  
>    meta = with stdenv.lib; {
> +    description = "A portable DjVu viewer (Qt5) and browser (nsdejavu) plugin";
>      homepage = http://djvu.sourceforge.net/djview4.html;

Please quote the url.
