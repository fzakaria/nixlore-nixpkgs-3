From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst-rtsp-server: Init at 1.12.3
Date: Fri, 30 Mar 2018 18:24:18 +0000
Message-ID: <37780.rc178343845@nixpkgs.nixlore.dev>
In-Reply-To: <37780.patch.6596abea2057@nixpkgs.nixlore.dev>
References: <37780@nixpkgs.nixlore.dev> <37780.patch.6596abea2057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37780#discussion_r178343845
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Gstreamer RTSP server";
> +    homepage    = "https://gstreamer.freedesktop.org";
> +    longDescription = ''
> +      a library on top of GStreamer for building an RTSP server.
> +    '';
> +    license     = licenses.lgpl2Plus;
> +    platforms   = platforms.linux ++ platforms.darwin;

Can you add yourself as a maintainer?
