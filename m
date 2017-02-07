From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dateutils: init at 0.4.1
Date: Tue, 07 Feb 2017 08:20:36 +0000
Message-ID: <22512.rc99765419@nixpkgs.nixlore.dev>
In-Reply-To: <22512.patch.70a7fe9d036e@nixpkgs.nixlore.dev>
References: <22512@nixpkgs.nixlore.dev> <22512.patch.70a7fe9d036e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22512#discussion_r99765419
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dateutils/default.nix b/pkgs/tools/misc/dateutils/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  src =fetchurl {
> +	url = "https://bitbucket.org/hroptatyr/dateutils/downloads/${name}.tar.xz";
> +	sha256 = "0y2jsmvilljbid14lzmk3kgvasn4h7hr6y3wwbr3lkgwfn4y9k3c";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Virtual lighttable and darkroom for photographers";

Please also fix the description, and any other metadata that may have been copypasted
