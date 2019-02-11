From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-good: Add missing xfixes/xdamage dependencies
Date: Mon, 11 Feb 2019 16:58:28 +0000
Message-ID: <54463.rc255599268@nixpkgs.nixlore.dev>
In-Reply-To: <54463.rc249772397@nixpkgs.nixlore.dev>
References: <54463@nixpkgs.nixlore.dev> <54463.rc249772397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54463#discussion_r255599268
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -6,6 +6,7 @@
>  , libsoup, libpulseaudio, libintl
>  , darwin, lame, mpg123, twolame
>  , gtkSupport ? false, gtk3 ? null
> +, xorg

I take this as an argument for using the explicit approach I have for now -- unless I misunderstood.
