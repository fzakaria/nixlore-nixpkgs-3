From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-csp: init at 3.5
Date: Wed, 14 Aug 2019 16:30:29 +0000
Message-ID: <64576.rc313969687@nixpkgs.nixlore.dev>
In-Reply-To: <64576.rc302582439@nixpkgs.nixlore.dev>
References: <64576@nixpkgs.nixlore.dev> <64576.rc302582439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64576#discussion_r313969687
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-csp-nonce/default.nix b/pkgs/development/python-modules/django-csp-nonce/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchPypi, buildPythonPackage, django }:
> +
> +buildPythonPackage rec {
> +  pname = "django_csp";

sure!
