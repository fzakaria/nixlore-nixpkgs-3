From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qstopmotion: init -> 2.3.2
Date: Sat, 17 Jun 2017 17:30:10 +0000
Message-ID: <26669.rc122573219@nixpkgs.nixlore.dev>
In-Reply-To: <26669.patch.40e231172ad7@nixpkgs.nixlore.dev>
References: <26669@nixpkgs.nixlore.dev> <26669.patch.40e231172ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26669#discussion_r122573219
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/qstopmotion/default.nix b/pkgs/applications/video/qstopmotion/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchurl, qt5, gstreamer, gstreamermm, gst_plugins_bad
> +, gst_plugins_base, gst_plugins_good, ffmpeg, guvcview, automoc4
> +, cmake, libxml2, gettext, pkgconfig, libgphoto2, gphoto2, v4l_utils
> +, libv4l, pcre }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "qstopmotion";

pname is unneeded. (But if you really want it, it's OK.)
