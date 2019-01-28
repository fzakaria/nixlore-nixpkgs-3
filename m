From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2016-05-31 -> 1.1
Date: Mon, 28 Jan 2019 15:04:05 +0000
Message-ID: <54813.rc251451557@nixpkgs.nixlore.dev>
In-Reply-To: <54813.patch.cdc3ee316fad@nixpkgs.nixlore.dev>
References: <54813@nixpkgs.nixlore.dev> <54813.patch.cdc3ee316fad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54813#discussion_r251451557
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/androguard/default.nix b/pkgs/development/python-modules/androguard/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, buildPythonPackage, fetchPypi, lib, future, networkx, pygments, lxml, colorama, matplotlib,
> +  asn1crypto, click, pydot, ipython, pyqt5, pyperclip }:
> +buildPythonPackage rec {
> +  version = "3.3.3";
> +  pname = "androguard";
> +
> +  src = fetchPypi {
> +      inherit pname version;

```suggestion
    inherit pname version;
```
