From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix magic-wormhole
Date: Mon, 04 Sep 2017 06:52:58 +0000
Message-ID: <28947.rc136753967@nixpkgs.nixlore.dev>
In-Reply-To: <28947.patch.7be78274f9ed@nixpkgs.nixlore.dev>
References: <28947@nixpkgs.nixlore.dev> <28947.patch.7be78274f9ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28947#discussion_r136753967
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/GeoIP/default.nix b/pkgs/development/python-modules/GeoIP/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, geoip, nose}:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";
> +  pname = "GeoIP";
> +  version = "1.3.2";
> +
> +  buildInputs = [ nose ];

checkInputs
