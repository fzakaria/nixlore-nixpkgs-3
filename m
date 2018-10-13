From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Sat, 13 Oct 2018 22:41:58 +0000
Message-ID: <47631.rc224973971@nixpkgs.nixlore.dev>
In-Reply-To: <47631.patch.ff444175b3a4@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev> <47631.patch.ff444175b3a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#discussion_r224973971
X-GitHub-Login: worldofpeace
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

probably should use `fetchPypi`
