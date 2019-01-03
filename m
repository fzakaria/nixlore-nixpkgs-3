From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Thu, 03 Jan 2019 03:29:38 +0000
Message-ID: <53261.rc244907308@nixpkgs.nixlore.dev>
In-Reply-To: <53261@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r244907308
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fuzzywuzzy/default.nix b/pkgs/development/python-modules/fuzzywuzzy/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, buildPythonPackage, python, fetchurl, python-Levenshtein, pycodestyle, hypothesis, pytest }:
> +
> +buildPythonPackage rec {
> +  version = "0.16.0";
> +  name = "fuzzywuzzy-${version}";
> +  src = fetchurl {

Same as https://github.com/NixOS/nixpkgs/pull/53261/files#r244907294
