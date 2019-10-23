From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openorienteering-mapper: 0.8.4 -> 0.9.0
Date: Wed, 23 Oct 2019 20:21:54 +0000
Message-ID: <71845.rc338258906@nixpkgs.nixlore.dev>
In-Reply-To: <71845.patch.ba1be4c533e6@nixpkgs.nixlore.dev>
References: <71845@nixpkgs.nixlore.dev> <71845.patch.ba1be4c533e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71845#discussion_r338258906
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/openorienteering-mapper/default.nix b/pkgs/applications/gis/openorienteering-mapper/default.nix
> @@ -40,9 +40,6 @@ stdenv.mkDerivation rec {
>      "-DMapper_PACKAGE_GDAL=0"
>      ]);
>  
> -  # Needs to be available when proj_api.h gets evaluted by CPP
> -  NIX_CFLAGS_COMPILE = [ "-DACCEPT_USE_OF_DEPRECATED_PROJ_API_H" ];

oh good, they bumped their proj usage :) good
