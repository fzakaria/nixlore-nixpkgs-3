From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 01:45:39 +0000
Message-ID: <53599.rc245855881@nixpkgs.nixlore.dev>
In-Reply-To: <53599.rc245832504@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.rc245832504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245855881
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tomlkit/default.nix b/pkgs/development/python-modules/tomlkit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, codecov
> +, black
> +}:
> +buildPythonPackage rec {
> +  pname = "tomlkit";
> +  version = "0.5.3";
> +
> +  src = fetchPypi {

Also wants poetry.
