From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libagar: init at 1.5
Date: Mon, 19 Sep 2016 03:56:31 +0000
Message-ID: <18070.rc79325814@nixpkgs.nixlore.dev>
In-Reply-To: <18070.rc79319067@nixpkgs.nixlore.dev>
References: <18070@nixpkgs.nixlore.dev> <18070.rc79319067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18070#discussion_r79325814
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libagar/default.nix b/pkgs/development/libraries/libagar/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  name = "libagar-${version}";
> +  version = srcs.version;
> +
> +  src = srcs.src;
> +
> +  hydraPlatforms = [];

more then happy to oblige :)
