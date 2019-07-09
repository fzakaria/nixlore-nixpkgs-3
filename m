From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django-simple-captcha: init at 0.5.6
Date: Tue, 09 Jul 2019 20:21:23 +0000
Message-ID: <64523.rc301776185@nixpkgs.nixlore.dev>
In-Reply-To: <64523.patch.f35088faf9d4@nixpkgs.nixlore.dev>
References: <64523@nixpkgs.nixlore.dev> <64523.patch.f35088faf9d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64523#discussion_r301776185
X-GitHub-Login: lsix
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

There is a `0.5.11` version available, why not upgrade to it now (https://pypi.org/project/django-simple-captcha/)?
