From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Wed, 27 Feb 2019 17:14:18 +0000
Message-ID: <53599.rc260853266@nixpkgs.nixlore.dev>
In-Reply-To: <53599.rc260729948@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.rc260729948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r260853266
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, virtualenv
> +, functools32
> +, pytest
> +}:
> +
> +let
> +  cleo6 = cleo.overrideAttrs (oldAttrs: rec {
> +    version = "0.6.8";

If you're sure it's never imported, feel free to go ahead. Thank you in advance!
