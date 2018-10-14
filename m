From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Sun, 14 Oct 2018 00:15:25 +0000
Message-ID: <47631.rc224975360@nixpkgs.nixlore.dev>
In-Reply-To: <47631.rc224973949@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev> <47631.rc224973949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#discussion_r224975360
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/peewee/default.nix b/pkgs/development/python-modules/peewee/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, cython
> +, sqlite
> +}:
> +
> +buildPythonPackage rec {
> +
> +  pname = "peewee";
> +  version = "3.7.0";

i cross fingers that they do not release a new version until tomorrow
