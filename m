From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tensorflow1.3 dependencies
Date: Thu, 24 Aug 2017 11:56:01 +0000
Message-ID: <28530.rc134995030@nixpkgs.nixlore.dev>
In-Reply-To: <28530.patch.96e1db5e7b54@nixpkgs.nixlore.dev>
References: <28530@nixpkgs.nixlore.dev> <28530.patch.96e1db5e7b54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28530#discussion_r134995030
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports_weakref/default.nix b/pkgs/development/python-modules/backports_weakref/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +    name = "${pname}-${version}";

2 spaces instead of four
