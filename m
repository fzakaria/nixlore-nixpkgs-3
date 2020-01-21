From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 21 Jan 2020 10:02:45 +0000
Message-ID: <76653.rc368907537@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc368819689@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc368819689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r368907537
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agda-categories/default.nix b/pkgs/development/libraries/agda/agda-categories/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildInputsAgda = [ standard-library ];
> +
> +  meta = with lib; {
> +    inherit (src.meta) homepage;
> +    description = "A new Categories library";
> +    license = licenses.bsd3;
> +    platforms = platforms.unix;
> +    hydraPlatforms = [];

That makes sense
