From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino-mk: init at 1.6.0
Date: Fri, 14 Dec 2018 21:12:28 +0000
Message-ID: <52112.rc241892792@nixpkgs.nixlore.dev>
In-Reply-To: <52112.patch.31c3d157aeb5@nixpkgs.nixlore.dev>
References: <52112@nixpkgs.nixlore.dev> <52112.patch.31c3d157aeb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52112#discussion_r241892792
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-mk/default.nix b/pkgs/development/arduino/arduino-mk/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  phases = ["installPhase"];
> +  installPhase = "cp -r $src $out";
> +
> +  meta = {
> +    description = "Makefile for Arduino sketches";
> +    homepage = https://github.com/sudar/Arduino-Makefile;
> +    license = stdenv.lib.licenses.lgpl21;
> +    maintainers = [];

Please do add yourself as a maintainer.
