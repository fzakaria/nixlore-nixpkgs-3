From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] 3to2: init at 1.1.1
Date: Tue, 25 Apr 2017 06:52:41 +0000
Message-ID: <25202.rc113118419@nixpkgs.nixlore.dev>
In-Reply-To: <25202.rc113117919@nixpkgs.nixlore.dev>
References: <25202@nixpkgs.nixlore.dev> <25202.rc113117919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25202#discussion_r113118419
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/3to2/default.nix b/pkgs/development/python-modules/3to2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "3to2";
> +  version = "1.1.1";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {

I tried fetchPypi, but I it 404s for some reason, I think it has something to do with the package name starting with a number instead of a character.
