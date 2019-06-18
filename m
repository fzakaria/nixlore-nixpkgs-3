From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-orienteering-mapper: init at 0.8.1
Date: Tue, 18 Jun 2019 20:23:46 +0000
Message-ID: <37326.rc295011283@nixpkgs.nixlore.dev>
In-Reply-To: <37326.rc295006446@nixpkgs.nixlore.dev>
References: <37326@nixpkgs.nixlore.dev> <37326.rc295006446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37326#discussion_r295011283
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/openorienteering-mapper/default.nix b/pkgs/applications/gis/openorienteering-mapper/default.nix
> @@ -0,0 +1,66 @@
> +{ stdenv, fetchFromGitHub, gdal, cmake, ninja, proj, clipper, zlib, qtbase, qttools
> +  , qtlocation, qtsensors, doxygen, cups, makeWrapper
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "OpenOrienteering-Mapper-${version}";

The rules are still evolving and I feel like this one is being phased out these days.
