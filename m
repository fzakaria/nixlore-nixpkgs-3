From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Sat, 13 Oct 2018 22:44:51 +0000
Message-ID: <47631.rc224974012@nixpkgs.nixlore.dev>
In-Reply-To: <47631.rc224973971@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev> <47631.rc224973971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#discussion_r224974012
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/peewee/default.nix b/pkgs/development/python-modules/peewee/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, sqlite
> +}:
> +
> +buildPythonPackage rec {
> +
> +  pname = "peewee";
> +  version = "3.7.0";
> +  src = fetchFromGitHub {

the pypi package is missing the tests
