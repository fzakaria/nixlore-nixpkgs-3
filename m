From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ausweisapp2: init at 1.20.0
Date: Tue, 31 Mar 2020 14:59:43 +0000
Message-ID: <81210.rc400983654@nixpkgs.nixlore.dev>
In-Reply-To: <81210.patch.9c83defd29bb@nixpkgs.nixlore.dev>
References: <81210@nixpkgs.nixlore.dev> <81210.patch.9c83defd29bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81210#discussion_r400983654
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ausweisapp2/default.nix b/pkgs/applications/misc/ausweisapp2/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, mkDerivation, fetchFromGitHub, cmake, pkgconfig, pcsclite, qtsvg, qttools, qtwebsockets
> +, qtquickcontrols2, qtgraphicaleffects }:
> +
> +mkDerivation rec {
> +  pname = "ausweisapp2";

I think we should stick to the exact upstream name, including casing (here and for the attrname in all-packages).
