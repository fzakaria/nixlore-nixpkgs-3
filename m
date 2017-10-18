From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Many packages used in computer animation industry
Date: Wed, 18 Oct 2017 00:36:39 +0000
Message-ID: <30503.rc145292179@nixpkgs.nixlore.dev>
In-Reply-To: <30503.patch.3cbecaadc21e@nixpkgs.nixlore.dev>
References: <30503@nixpkgs.nixlore.dev> <30503.patch.3cbecaadc21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30503#discussion_r145292179
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/partio/default.nix b/pkgs/development/libraries/partio/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "C++ (with python bindings) library for easily reading/writing/manipulating common animation particle formats such as PDB, BGEO, PTC";
> +    homepage = "https://www.disneyanimation.com/technology/partio.html";
> +    license = {
> +      fullName = "Partio software";
> +      url = "http://wdas.github.io/partio/doxygen/license.html";
> +    };

bsd3?
