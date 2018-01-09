From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Tue, 09 Jan 2018 13:03:04 +0000
Message-ID: <32760.rc160399994@nixpkgs.nixlore.dev>
In-Reply-To: <32760.patch.79c358b1bd10@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.patch.79c358b1bd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r160399994
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyparser/default.nix b/pkgs/development/python-modules/pyparser/default.nix
> @@ -0,0 +1,56 @@
> +{ buildPythonPackage, fetchPypi, fetchpatch, python, stdenv, parse }:
> +
> +let
> +  # pyparser only builds with parse == 1.6.5
> +  parse = buildPythonPackage rec {

As mentioned by @FRidh, this should not be. I don't know how to do this, though.
