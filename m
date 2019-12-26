From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.django-simple-captcha: init at 0.5.12
Date: Thu, 26 Dec 2019 16:58:57 +0000
Message-ID: <76515.rc361494557@nixpkgs.nixlore.dev>
In-Reply-To: <76515.patch.c080f3f85ae1@nixpkgs.nixlore.dev>
References: <76515@nixpkgs.nixlore.dev> <76515.patch.c080f3f85ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76515#discussion_r361494557
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-simple-captcha/default.nix b/pkgs/development/python-modules/django-simple-captcha/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, buildPythonPackage, fetchPypi, python, six, testfixtures,
> +django, django-ranged-response, pillow,
> +withTTS ? true, flite }:
> +
> +buildPythonPackage rec {
> +  pname = "django-simple-captcha";
> +  version = "0.5.12";

```suggestion
  version = "0.5.12";

```
