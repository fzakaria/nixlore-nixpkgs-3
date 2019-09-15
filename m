From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.percol: mark broken
Date: Sun, 15 Sep 2019 21:23:26 +0000
Message-ID: <68819.rc324481815@nixpkgs.nixlore.dev>
In-Reply-To: <68819.patch.ca1a2467418f@nixpkgs.nixlore.dev>
References: <68819@nixpkgs.nixlore.dev> <68819.patch.ca1a2467418f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68819#discussion_r324481815
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/percol/default.nix b/pkgs/development/python-modules/percol/default.nix
> @@ -1,7 +1,5 @@
> -{ stdenv
> -, buildPythonPackage
> -, fetchPypi
> -, isPy3k
> +{ lib, buildPythonPackage, fetchPypi, isPy3K

typo
```suggestion
{ lib, buildPythonPackage, fetchPypi, isPy3k
```
