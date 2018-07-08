From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.8.1
Date: Sun, 08 Jul 2018 14:05:34 +0000
Message-ID: <43219.rc200841741@nixpkgs.nixlore.dev>
In-Reply-To: <43219.patch.268cef24903f@nixpkgs.nixlore.dev>
References: <43219@nixpkgs.nixlore.dev> <43219.patch.268cef24903f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43219#discussion_r200841741
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
> @@ -1,38 +1,28 @@
> [...]
> -  minorversion = "2";
> +  majorversion = "0.8";
> +  minorversion = "1";
>  in buildPythonApplication rec {
>    pname = "dkimpy";
>    version = "${majorversion}.${minorversion}";
>  
>    src = fetchurl {

Any reason not to use `fetchPypi`?
