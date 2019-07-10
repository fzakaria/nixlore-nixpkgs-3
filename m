From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-maintenance-mode: init at 0.13.1
Date: Wed, 10 Jul 2019 19:03:32 +0000
Message-ID: <64520.rc302224972@nixpkgs.nixlore.dev>
In-Reply-To: <64520.rc301771697@nixpkgs.nixlore.dev>
References: <64520@nixpkgs.nixlore.dev> <64520.rc301771697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64520#discussion_r302224972
X-GitHub-Login: risicle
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

I sympathize with being stuck on older versions of e.g. django - is dropping support for older djangos a deliberate move in 0.13.3 by the project authors? If not, do let them know it's not working for you.
