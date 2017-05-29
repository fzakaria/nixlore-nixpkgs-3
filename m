From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: Add hdf4 support
Date: Mon, 29 May 2017 15:19:29 +0000
Message-ID: <26039.rc118955001@nixpkgs.nixlore.dev>
In-Reply-To: <26039.rc118711706@nixpkgs.nixlore.dev>
References: <26039@nixpkgs.nixlore.dev> <26039.rc118711706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26039#discussion_r118955001
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -41,6 +46,7 @@ composableDerivation.composableDerivation {} (fixed: rec {
>      "--with-python"               # optional
>      "--with-static-proj4=${proj}" # optional
>      "--with-geos=${geos}/bin/geos-config"# optional
> +    "--with-hdf4=${hdf4}"

Done. I'll also look into the multiple outputs issue.
