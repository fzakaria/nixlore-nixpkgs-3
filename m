From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python packages
Date: Sun, 23 Jun 2019 17:18:33 +0000
Message-ID: <63692.rc296490398@nixpkgs.nixlore.dev>
In-Reply-To: <63692.rc296489850@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev> <63692.rc296489850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692#discussion_r296490398
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django_tables2/default.nix b/pkgs/development/python-modules/django_tables2/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildPythonPackage, fetchPypi, django }:
> +
> +buildPythonPackage rec {
> +  pname = "django-tables2";

The package is called django-tables2, see https://pypi.org/project/django-tables2/
