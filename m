From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 18 Jan 2019 00:45:24 +0000
Message-ID: <53782.rc248894084@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.ec669e2ca343@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.ec669e2ca343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r248894084
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/audio-metadata/default.nix b/pkgs/development/python-modules/audio-metadata/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, more-itertools
> +, pprintpp
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "audio-metadata";
> +  version = "0.3.0";
> +

This package dosen't have any tests.
