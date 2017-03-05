From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python user documentation: fix code highlighting, use valid Nix expressions
Date: Sun, 05 Mar 2017 17:17:55 +0000
Message-ID: <23535.rc104318133@nixpkgs.nixlore.dev>
In-Reply-To: <23535.patch.7132f8474b10@nixpkgs.nixlore.dev>
References: <23535@nixpkgs.nixlore.dev> <23535.patch.7132f8474b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23535#discussion_r104318133
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -474,22 +491,27 @@ The `buildPythonPackage` function is implemented in
> [...]
> -        homepage = http://twistedmatrix.com/;
> -        description = "Twisted, an event-driven networking engine written in Python";
> -        license = stdenv.lib.licenses.mit; };
> -      };
> +    meta = {
> +      homepage = http://twistedmatrix.com/;
> +      description = "Twisted, an event-driven networking engine written in Python";
> +      license = stdenv.lib.licenses.mit; };

Sure we need this closing `};`?
