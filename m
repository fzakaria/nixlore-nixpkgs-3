From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pdfrw and pagelabels
Date: Fri, 11 Oct 2019 14:26:32 +0000
Message-ID: <69637.rc334018563@nixpkgs.nixlore.dev>
In-Reply-To: <69637.patch.972df3c37c15@nixpkgs.nixlore.dev>
References: <69637@nixpkgs.nixlore.dev> <69637.patch.972df3c37c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69637#discussion_r334018563
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfrw/default.nix b/pkgs/development/python-modules/pdfrw/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, buildPythonPackage, fetchPypi, mupdf, swig }:
> +buildPythonPackage rec {

add a line here as well :)
```suggestion

buildPythonPackage rec {
```
