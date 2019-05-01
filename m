From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer-1.16.0
Date: Wed, 01 May 2019 16:57:45 +0000
Message-ID: <54398.rc280136517@nixpkgs.nixlore.dev>
In-Reply-To: <54398.patch.8d495e04c886@nixpkgs.nixlore.dev>
References: <54398@nixpkgs.nixlore.dev> <54398.patch.8d495e04c886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54398#discussion_r280136517
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -58,10 +62,27 @@ stdenv.mkDerivation rec {
>      libXext # present feature but undeclared in meson_options.txt, see https://gitlab.freedesktop.org/gstreamer/gst-plugins-good/issues/553

Resolved in https://gitlab.freedesktop.org/gstreamer/gst-plugins-good/merge_requests/88?
