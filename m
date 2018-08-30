From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Thu, 30 Aug 2018 21:45:39 +0000
Message-ID: <44086.rc214190903@nixpkgs.nixlore.dev>
In-Reply-To: <44086.r151194648@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.r151194648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r214190903
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-crispy-forms/default.nix b/pkgs/development/python-modules/django-crispy-forms/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  version = "1.7.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0pv7y648i8iz7mf64gkjizpbx5d01ap2s4vqqa30n38if6wvlljr";
> +  };
> +
> +  doCheck = false;

Why? Add a comment. For the other packages as well.
