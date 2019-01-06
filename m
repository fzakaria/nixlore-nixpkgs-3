From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Sun, 06 Jan 2019 14:57:11 +0000
Message-ID: <53261.rc245511522@nixpkgs.nixlore.dev>
In-Reply-To: <53261.rc245488669@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev> <53261.rc245488669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r245511522
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fuzzywuzzy/default.nix b/pkgs/development/python-modules/fuzzywuzzy/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildPythonPackage, python, fetchFromGitHub, python-Levenshtein, pycodestyle, hypothesis, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "fuzzywuzzy";
> +  version = "0.16.0";

Done
