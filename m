From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin.deepin-turbo: init at 0.0.2
Date: Mon, 08 Apr 2019 06:24:31 +0000
Message-ID: <59122.rc272898479@nixpkgs.nixlore.dev>
In-Reply-To: <59122.rc272844609@nixpkgs.nixlore.dev>
References: <59122@nixpkgs.nixlore.dev> <59122.rc272844609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59122#discussion_r272898479
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-turbo/default.nix b/pkgs/desktops/deepin/deepin-turbo/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, qtbase, deepin }:
> +
> +stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";

Sorry about that.
