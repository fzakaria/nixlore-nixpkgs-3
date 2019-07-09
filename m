From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-maintenance-mode: init at 0.13.1
Date: Tue, 09 Jul 2019 20:09:48 +0000
Message-ID: <64520.rc301771697@nixpkgs.nixlore.dev>
In-Reply-To: <64520.patch.91364bd28b25@nixpkgs.nixlore.dev>
References: <64520@nixpkgs.nixlore.dev> <64520.patch.91364bd28b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64520#discussion_r301771697
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-maintenance-mode/default.nix b/pkgs/development/python-modules/django-maintenance-mode/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchPypi, buildPythonPackage,
> +  mock, django }:
> +buildPythonPackage rec {
> +  pname = "django-maintenance-mode";
> +  version = "0.13.1";

According to https://pypi.org/project/django-maintenance-mode/ there is a 0.13.3 version available. Any specific reason not to use it?
