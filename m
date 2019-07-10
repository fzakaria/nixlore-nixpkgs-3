From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django-simple-captcha: init at 0.5.6
Date: Wed, 10 Jul 2019 11:53:31 +0000
Message-ID: <64523.rc302024638@nixpkgs.nixlore.dev>
In-Reply-To: <64523.rc301776537@nixpkgs.nixlore.dev>
References: <64523@nixpkgs.nixlore.dev> <64523.rc301776537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64523#discussion_r302024638
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-simple-captcha/default.nix b/pkgs/development/python-modules/django-simple-captcha/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchurl, buildPythonPackage, mock, 
> +django, django-ranged-response, pillow }:
> +
> +buildPythonPackage rec {
> +  pname = "django-simple-captcha";
> +  version = "0.5.6";
> +
> +  src = fetchurl {

I tried PyPi, but there's no `.tar.gz` file available for `0.5.6` and I wasn't able to build from the `.whl` yet :(
