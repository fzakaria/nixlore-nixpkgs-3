From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Sat, 03 Feb 2018 08:46:26 +0000
Message-ID: <32760.rc165809082@nixpkgs.nixlore.dev>
In-Reply-To: <32760.rc160399994@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.rc160399994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r165809082
X-GitHub-Login: FRidh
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

I don't mind helping out, but this needs a bit more effort. Mainly, check and verify that your contribution is according to the (Python) contributing guidelines because it gets very tiring having to note certain parts have not been checked.
