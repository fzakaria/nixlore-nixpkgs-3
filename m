From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gtimelog: 0.9.1 -> unstable-2020-05-16
Date: Sat, 15 Aug 2020 15:30:46 +0000
Message-ID: <66332.rc471003423@nixpkgs.nixlore.dev>
In-Reply-To: <66332.patch.b2d0d5441931@nixpkgs.nixlore.dev>
References: <66332@nixpkgs.nixlore.dev> <66332.patch.b2d0d5441931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66332#discussion_r471003423
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gtimelog/default.nix b/pkgs/development/python-modules/gtimelog/default.nix
> @@ -1,43 +1,58 @@
> [...]
> +{ stdenv, fetchFromGitHub, makeWrapper
> +, glibcLocales, gobject-introspection, gtk3, libsoup, libsecret
> +, buildPythonPackage, python
> +, pygobject3, freezegun, mock
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage {

```suggestion
buildPythonPackage rec {
```
