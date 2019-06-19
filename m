From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-crispy-forms: init at 1.7.2
Date: Wed, 19 Jun 2019 12:37:43 +0000
Message-ID: <63502.rc295273223@nixpkgs.nixlore.dev>
In-Reply-To: <63502.patch.fe2d76f7f5e9@nixpkgs.nixlore.dev>
References: <63502@nixpkgs.nixlore.dev> <63502.patch.fe2d76f7f5e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63502#discussion_r295273223
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-crispy-forms/default.nix b/pkgs/development/python-modules/django-crispy-forms/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv
> +, fetchPypi
> +, buildPythonPackage
> +}:
> +buildPythonPackage rec {

Not sure whether you need to use `rec` here...
