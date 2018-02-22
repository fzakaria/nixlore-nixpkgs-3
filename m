From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Thu, 22 Feb 2018 10:04:42 +0000
Message-ID: <34980.rc169906713@nixpkgs.nixlore.dev>
In-Reply-To: <34980.patch.622a3df21d3e@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev> <34980.patch.622a3df21d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#discussion_r169906713
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
> @@ -1,20 +1,22 @@
> [...]
>  buildPythonApplication rec {
> -  name = "${pname}-${version}";
>    pname = "dkimpy";
> -  majorversion = "0.6";
> -  minorversion = "2";
>    version = "${majorversion}.${minorversion}";
>  
>    src = fetchurl {

`fetchPypi` if possible
