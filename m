From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 11 Jan 2019 00:13:51 +0000
Message-ID: <53782.rc246967714@nixpkgs.nixlore.dev>
In-Reply-To: <53782.rc246967324@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.rc246967324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r246967714
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/audio-metadata/default.nix b/pkgs/development/python-modules/audio-metadata/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, more-itertools
> +, pprintpp
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "audio-metadata";
> +  version = "0.2.0";
> +

Actual constraint is here https://github.com/thebigmunch/audio-metadata/blob/d53cf68258fba959663945625eefff4fcb413280/pyproject.toml#L20
