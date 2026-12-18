From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.django-cms: 5.0.6 -> 5.1.3
Date: Fri, 18 Dec 2026 20:25:10 +0000
Message-ID: <600849.rc4982867261@nixpkgs.nixlore.dev>
In-Reply-To: <600849.patch.2e5b9e220539@nixpkgs.nixlore.dev>
References: <600849@nixpkgs.nixlore.dev> <600849.patch.2e5b9e220539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600849#discussion_r4982867261
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangocms-text/default.nix b/pkgs/development/python-modules/djangocms-text/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "djangocms-text";
> +  version = "1.1.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {

fetchFromGitHub is preferred
