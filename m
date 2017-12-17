From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Sun, 17 Dec 2017 19:03:39 +0000
Message-ID: <32760.rc157376744@nixpkgs.nixlore.dev>
In-Reply-To: <32760.patch.de3e85a7abf8@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.patch.de3e85a7abf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r157376744
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arxiv2bib/default.nix b/pkgs/development/python-modules/arxiv2bib/default.nix
> @@ -0,0 +1,21 @@
> +{ buildPythonPackage , fetchPypi , python , stdenv }:
> +
> +buildPythonPackage rec {
> +  pname = "arxiv2bib";
> +  version = "1.0.8";
> +  name = "${pname}-${version}";

Don't set name. Its not required anymore with `buildPython*`
