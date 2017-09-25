From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add Kerberos support
Date: Mon, 25 Sep 2017 21:56:41 +0000
Message-ID: <29783.rc140909900@nixpkgs.nixlore.dev>
In-Reply-To: <29783.patch.2d903b8da2f2@nixpkgs.nixlore.dev>
References: <29783@nixpkgs.nixlore.dev> <29783.patch.2d903b8da2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29783#discussion_r140909900
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -73,6 +74,7 @@ stdenv.mkDerivation (rec {
>    ++ lib.optional  pulseaudioSupport libpulseaudio # only headers are needed
>    ++ lib.optionals ffmpegSupport [ gstreamer gst-plugins-base ]
>    ++ lib.optional  gtk3Support gtk3;
> +  ++ lib.optional  gssSupport kerberos;

Syntax error here
