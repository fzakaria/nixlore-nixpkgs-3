From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timelapse-deflicker: init at 142acd1
Date: Sat, 20 May 2017 10:23:54 +0000
Message-ID: <25904.rc117606750@nixpkgs.nixlore.dev>
In-Reply-To: <25904.rc117605923@nixpkgs.nixlore.dev>
References: <25904@nixpkgs.nixlore.dev> <25904.rc117605923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25904#discussion_r117606750
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/timelapse-deflicker/default.nix b/pkgs/applications/graphics/timelapse-deflicker/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  buildInputs = with perlPackages; [ makeWrapper perl PerlMagick TermProgressBar ImageExifTool FileType ClassMethodMaker ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Simple script to deflicker images taken for timelapses";
> +    homepage = https://github.com/cyberang3l/timelapse-deflicker;
> +    license = licenses.gpl3;
> +    platforms = platforms.unix;

Cool, I updated the PR. I assume the maintainer key must match my username on GitHub?
