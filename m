From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Thu, 28 May 2020 15:21:26 +0000
Message-ID: <88012.rc431921112@nixpkgs.nixlore.dev>
In-Reply-To: <88012.patch.aeaa93c7e705@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev> <88012.patch.aeaa93c7e705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#discussion_r431921112
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webbrowser/default.nix b/pkgs/applications/networking/browsers/webbrowser/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +, python2, autoconf213, yasm, perl, ccache
> +, unzip, gnome2, gnum4
> +
> +# Runtime
> +, xorg, zip, freetype, fontconfig, glibc, libffi
> +, dbus, dbus-glib, gtk2, alsaLib, jack2, ffmpeg
> +
> +, withGTK3 ? false, gtk3

you say it doesn't work, so please remove (or fix) the gtk3 option
