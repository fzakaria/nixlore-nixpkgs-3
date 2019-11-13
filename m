From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gstreamer 1.16.1
Date: Wed, 13 Nov 2019 23:06:02 +0000
Message-ID: <70690.rc346050666@nixpkgs.nixlore.dev>
In-Reply-To: <70690.patch.7dff4003ba1a@nixpkgs.nixlore.dev>
References: <70690@nixpkgs.nixlore.dev> <70690.patch.7dff4003ba1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70690#discussion_r346050666
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
> @@ -5,11 +5,11 @@
> [...]
>    pname = "gst-vaapi";
> -  version = "1.16.0";
> +  version = "1.16.1";
>  
>    src = fetchurl {
> -    url = "${meta.homepage}/src/${pname}/${pname}-${version}.tar.xz";
> -    sha256 = "07qpynamiz0lniqajcaijh3n7ixs4lfk9a5mfk50sng0dricwzsf";
> +    url = "${meta.homepage}/src/gstreamer-vaapi/gstreamer-vaapi-${version}.tar.xz";

Was this renamed?
