From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: init at 2.2.0
Date: Fri, 24 Mar 2017 10:26:17 +0000
Message-ID: <24278.rc107873059@nixpkgs.nixlore.dev>
In-Reply-To: <24278.rc107872137@nixpkgs.nixlore.dev>
References: <24278@nixpkgs.nixlore.dev> <24278.rc107872137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24278#discussion_r107873059
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eccodes/default.nix b/pkgs/development/libraries/eccodes/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ netcdf
> +                  openjpeg
> +                  gfortran
> +                ];
> +  propagatedBuildInputs = stdenv.lib.optionals enablePython [

Done
