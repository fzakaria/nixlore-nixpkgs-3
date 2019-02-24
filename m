From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init pythonPackages.firetv for home-assistant
Date: Sun, 24 Feb 2019 23:06:47 +0000
Message-ID: <56324.rc259646541@nixpkgs.nixlore.dev>
In-Reply-To: <56324.patch.2dad6f4836af@nixpkgs.nixlore.dev>
References: <56324@nixpkgs.nixlore.dev> <56324.patch.2dad6f4836af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56324#discussion_r259646541
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -146,6 +146,12 @@ in {
>  
>    absl-py = callPackage ../development/python-modules/absl-py { };
>  
> +  adb-homeassistant = callPackage ../development/python-modules/adb-homeassistant { };
> +
> +  pure-python-adb-homeassistant = callPackage ../development/python-modules/pure-python-adb-homeassistant { };
> +
> +  firetv = callPackage ../development/python-modules/firetv { };

Please try to have the attributes ordered somewhat alphabetically.
