From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: Add hdf4 support
Date: Fri, 26 May 2017 14:16:25 +0000
Message-ID: <26039.rc118711706@nixpkgs.nixlore.dev>
In-Reply-To: <26039.patch.7b25d31825ef@nixpkgs.nixlore.dev>
References: <26039@nixpkgs.nixlore.dev> <26039.patch.7b25d31825ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26039#discussion_r118711706
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -41,6 +46,7 @@ composableDerivation.composableDerivation {} (fixed: rec {
>      "--with-python"               # optional
>      "--with-static-proj4=${proj}" # optional
>      "--with-geos=${geos}/bin/geos-config"# optional
> +    "--with-hdf4=${hdf4}"

can you add the note that this is optional
