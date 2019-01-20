From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transifex-client: init at 0.13.5
Date: Sun, 20 Jan 2019 23:00:57 +0000
Message-ID: <54162.rc249299962@nixpkgs.nixlore.dev>
In-Reply-To: <54162.patch.96a8320aaaec@nixpkgs.nixlore.dev>
References: <54162@nixpkgs.nixlore.dev> <54162.patch.96a8320aaaec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54162#discussion_r249299962
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/transifex-client/default.nix b/pkgs/tools/text/transifex-client/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, buildPythonApplication, fetchPypi
> +, python-slugify, requests, urllib3 }:
> +
> +let
> +  # Requires an older urllib3 version

Does this package really require a different version of `urllib3` or is it just a version range check that could be patched?
