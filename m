From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-good: Add missing xfixes/xdamage dependencies
Date: Tue, 22 Jan 2019 16:50:22 +0000
Message-ID: <54463.rc249868046@nixpkgs.nixlore.dev>
In-Reply-To: <54463.rc249772397@nixpkgs.nixlore.dev>
References: <54463@nixpkgs.nixlore.dev> <54463.rc249772397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54463#discussion_r249868046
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

Where is it described how that works and what it will pass?

Unless it's described somewhere so it's obvious to readers where it comes from, I'd like to use the current approach which leaves no doubt.
