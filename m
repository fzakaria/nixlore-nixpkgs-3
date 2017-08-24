From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tensorflow1.3 dependencies
Date: Thu, 24 Aug 2017 11:56:05 +0000
Message-ID: <28530.rc134995047@nixpkgs.nixlore.dev>
In-Reply-To: <28530.r58353856@nixpkgs.nixlore.dev>
References: <28530@nixpkgs.nixlore.dev> <28530.r58353856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28530#discussion_r134995047
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bleach/1.5.nix b/pkgs/development/python-modules/bleach/1.5.nix
> @@ -0,0 +1,38 @@
> +{ stdenv
> +, buildPythonPackage
> +, six
> +, html5lib
> +}:
> +
> +buildPythonPackage rec {
> +    pname = "bleach";

2 spaces instead of four
