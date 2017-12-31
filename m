From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pysigset: init at 0.3.2
Date: Sun, 31 Dec 2017 17:09:56 +0000
Message-ID: <33252.rc159144156@nixpkgs.nixlore.dev>
In-Reply-To: <33252.patch.b7681eddba4b@nixpkgs.nixlore.dev>
References: <33252@nixpkgs.nixlore.dev> <33252.patch.b7681eddba4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33252#discussion_r159144156
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysigset/default.nix b/pkgs/development/python-modules/pysigset/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "pysigset";
> +  version = "0.3.2";
> +  name  = "${pname}-${version}";

name can be dropped
