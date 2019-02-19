From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kodi v18 with InputStream Adaptive
Date: Tue, 19 Feb 2019 12:56:26 +0000
Message-ID: <49445.rc258026041@nixpkgs.nixlore.dev>
In-Reply-To: <49445.patch.bcb57f6c571e@nixpkgs.nixlore.dev>
References: <49445@nixpkgs.nixlore.dev> <49445.patch.bcb57f6c571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49445#discussion_r258026041
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
> @@ -86,29 +83,29 @@ let
> [...]
> -  libdvdcss = kodiDependency {
> +  libdvdcss = kodiDependency rec {
>      name              = "libdvdcss";
> -    version           = "20160215";
> -    rev               = "2f12236bc1c92f73c21e973363f79eb300de603f";
> -    sha256            = "198r0q73i55ga1dvyqq9nfcri0zq08b94hy8671lg14i3izx44dd";
> +    version           = "1.4.2";
> +    rev               = "${version}-${rel}-Beta-5";

And this?
