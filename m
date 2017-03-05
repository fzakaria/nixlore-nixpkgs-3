From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez: also install gatttools
Date: Sun, 05 Mar 2017 21:06:02 +0000
Message-ID: <23540.rc104324403@nixpkgs.nixlore.dev>
In-Reply-To: <23540.rc104324397@nixpkgs.nixlore.dev>
References: <23540@nixpkgs.nixlore.dev> <23540.rc104324397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23540#discussion_r104324403
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/bluez5_28.nix b/pkgs/os-specific/linux/bluez/bluez5_28.nix
> @@ -22,7 +22,7 @@ in stdenv.mkDerivation rec {
>        readline libsndfile udev libical
>        # Disables GStreamer; not clear what it gains us other than a
>        # zillion extra dependencies.
> -      # gstreamer gst-plugins-base 
> +      # gstreamer gst_plugins_base

Or "leave it unchanged" is what I mean.
