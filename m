From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tifffile: init at v0.13.0
Date: Sat, 13 Jan 2018 17:47:14 +0000
Message-ID: <33750.rc161377636@nixpkgs.nixlore.dev>
In-Reply-To: <33750.rc161010885@nixpkgs.nixlore.dev>
References: <33750@nixpkgs.nixlore.dev> <33750.rc161010885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33750#discussion_r161377636
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tifffile/default.nix b/pkgs/development/python-modules/tifffile/default.nix
> @@ -0,0 +1,25 @@
> +{lib, stdenv, fetchFromGitHub, python, buildPythonPackage, isPyPy, isPy27, numpy, nose,
> + enum34, pythonOlder, futures}:
> +
> +buildPythonPackage rec {
> +  pname = "tifffile";
> +  rev = "v0.13.0";
> +  name = "${pname}-${rev}";

...no name attribute needed
