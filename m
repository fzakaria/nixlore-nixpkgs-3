From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-crispy-forms: init at 1.7.2
Date: Wed, 19 Jun 2019 20:10:22 +0000
Message-ID: <63502.rc295502327@nixpkgs.nixlore.dev>
In-Reply-To: <63502.rc295273223@nixpkgs.nixlore.dev>
References: <63502@nixpkgs.nixlore.dev> <63502.rc295273223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63502#discussion_r295502327
X-GitHub-Login: alex-ameen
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

Follow up: removing `rec` causes bots to reject the PR because of bad output paths.
