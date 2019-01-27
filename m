From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Sun, 27 Jan 2019 14:41:35 +0000
Message-ID: <44086.rc251239827@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc251037494@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc251037494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251239827
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, fetchPypi, python
> +, django, django-crispy-forms, djangorestframework, mock, pytz }:
> +
> +buildPythonPackage rec {
> +  pname = "django-filter";
> +  version = "2.0.0";

Fixed: https://github.com/NixOS/nixpkgs/commit/2e9ce4e3d30b0ea312abbd7d68556c8dfc0b9d57
