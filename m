From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Sat, 05 Jan 2019 21:06:39 +0000
Message-ID: <53261.rc245488669@nixpkgs.nixlore.dev>
In-Reply-To: <53261@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r245488669
X-GitHub-Login: worldofpeace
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

I'm seeing https://github.com/seatgeek/fuzzywuzzy/releases/tag/0.17.0 on their github. 
I think we should use that version.
