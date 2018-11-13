From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.arelle: 2017-08-24 -> 18.3
Date: Tue, 13 Nov 2018 13:21:32 +0000
Message-ID: <50308.rc233033806@nixpkgs.nixlore.dev>
In-Reply-To: <50308.patch.eaef9bc7d6f3@nixpkgs.nixlore.dev>
References: <50308@nixpkgs.nixlore.dev> <50308.patch.eaef9bc7d6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50308#discussion_r233033806
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
> @@ -1,12 +1,12 @@
> [...]
> -  sphinx_1_2, lxml, isodate, numpy, pytest,
> -  tkinter ? null, py3to2, isPy3k,
> +  sphinx, lxml, isodate, numpy, pytest, openpyxl,
> +  tkinter ? null, py3to2, isPy3k, python,
>    ... }:
>  
>  buildPythonPackage rec {
>    pname = "arelle-${version}${lib.optionalString (!gui) "-headless"}";

no version in here
