From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Thu, 29 Nov 2018 07:19:49 +0000
Message-ID: <49409.rc237374618@nixpkgs.nixlore.dev>
In-Reply-To: <49409.rc236849042@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.rc236849042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r237374618
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairosvg/1_x.nix b/pkgs/development/python-modules/cairosvg/1_x.nix
> @@ -0,0 +1,34 @@
> [...]
> +  checkPhase = ''
> +    FONTCONFIG_FILE=${fontconfig.out}/etc/fonts/fonts.conf nosetests .
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://cairosvg.org;
> +    license = licenses.lgpl3;
> +    description = "SVG converter based on Cairo";

I fixed this but now it's gone..
