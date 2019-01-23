From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-good: Add missing xfixes/xdamage dependencies
Date: Wed, 23 Jan 2019 07:33:48 +0000
Message-ID: <54463.rc250080045@nixpkgs.nixlore.dev>
In-Reply-To: <54463.rc249772397@nixpkgs.nixlore.dev>
References: <54463@nixpkgs.nixlore.dev> <54463.rc249772397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54463#discussion_r250080045
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -6,6 +6,7 @@
>  , libsoup, libpulseaudio, libintl
>  , darwin, lame, mpg123, twolame
>  , gtkSupport ? false, gtk3 ? null
> +, xorg

`callPackage`, and especially what it actually does — let alone how, is basically not described well anywhere (I could say https://github.com/NixOS/nixpkgs/blob/1578559e65f21d34caffc885eecfda87322f4ed2/lib/customisation.nix#L87 and https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/splice.nix#L124 and the second place does mention `xorg`, but it is not exactly easy to find without having an idea in advance)
