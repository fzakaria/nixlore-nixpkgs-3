From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mail-parser: init at 3.3.1
Date: Fri, 11 May 2018 14:32:02 +0000
Message-ID: <40353.rc187632206@nixpkgs.nixlore.dev>
In-Reply-To: <40353.rc187629968@nixpkgs.nixlore.dev>
References: <40353@nixpkgs.nixlore.dev> <40353.rc187629968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40353#discussion_r187632206
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mail-parser/default.nix b/pkgs/development/python-modules/mail-parser/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, pkgs, buildPythonPackage, fetchPypi, ipaddress, six, simplejson }:
> +
> +buildPythonPackage rec {
> + pname = "mail-parser";
> + version = "3.3.1";
> +
> +   src = fetchPypi {

 @FRidh  Fixed (sorry for that)
