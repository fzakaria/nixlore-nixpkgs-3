From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django-simple-captcha: init at 0.5.6
Date: Tue, 13 Aug 2019 08:24:24 +0000
Message-ID: <64523.rc313273450@nixpkgs.nixlore.dev>
In-Reply-To: <64523.rc301776185@nixpkgs.nixlore.dev>
References: <64523@nixpkgs.nixlore.dev> <64523.rc301776185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64523#discussion_r313273450
X-GitHub-Login: mmahut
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

Yes, please see ``pg8000`` and ``pg8000_1_12`` as an example.
