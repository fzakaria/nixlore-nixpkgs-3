From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspace: init at 0.11.1
Date: Mon, 18 Jun 2018 14:30:14 +0000
Message-ID: <42149.rc196099592@nixpkgs.nixlore.dev>
In-Reply-To: <42149.rc196083587@nixpkgs.nixlore.dev>
References: <42149@nixpkgs.nixlore.dev> <42149.rc196083587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42149#discussion_r196099592
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/openspace/default.nix b/pkgs/applications/science/astronomy/openspace/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  
> +  buildInputs = [
> +    makeWrapper cmake
> +    curl boost gdal glew soil
> +    libX11 libXi libXxf86vm libXcursor libXrandr libXinerama
> +  ];
> +
> +  patches = [

Maybe I could fetch this file from github with `fetchurl`, and manually replace the matching files in the source tree ?
