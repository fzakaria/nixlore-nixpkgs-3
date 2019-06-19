From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hiredis-py: init at 1.0.0
Date: Wed, 19 Jun 2019 12:39:04 +0000
Message-ID: <63509.rc295273761@nixpkgs.nixlore.dev>
In-Reply-To: <63509.patch.c004ea685ac9@nixpkgs.nixlore.dev>
References: <63509@nixpkgs.nixlore.dev> <63509.patch.c004ea685ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63509#discussion_r295273761
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hiredis-py/default.nix b/pkgs/development/python-modules/hiredis-py/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv
> +, fetchurl
> +, buildPythonPackage
> +}:
> +buildPythonPackage rec {

Not sure whether you need `rec` here.
