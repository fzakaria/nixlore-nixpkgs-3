From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: init at 1.10.45
Date: Sun, 08 Jul 2018 04:45:13 +0000
Message-ID: <43142.rc200829121@nixpkgs.nixlore.dev>
In-Reply-To: <43142.patch.0eef67d9fdf9@nixpkgs.nixlore.dev>
References: <43142@nixpkgs.nixlore.dev> <43142.patch.0eef67d9fdf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43142#discussion_r200829121
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/super-productivity/default.nix b/pkgs/applications/networking/super-productivity/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      --prefix PATH : "${xprintidle-ng}/bin"
> +
> +    # Fix the desktop link
> +    substituteInPlace $out/share/applications/superproductivity.desktop \
> +      --replace /opt/superProductivity/ $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {

No maintainer?
