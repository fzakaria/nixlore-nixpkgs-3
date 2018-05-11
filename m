From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] pythonPackages.configobj: enable tests
Date: Fri, 11 May 2018 03:31:30 +0000
Message-ID: <40231.rc187513008@nixpkgs.nixlore.dev>
In-Reply-To: <40231.rc187397653@nixpkgs.nixlore.dev>
References: <40231@nixpkgs.nixlore.dev> <40231.rc187397653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40231#discussion_r187513008
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/configobj/default.nix b/pkgs/development/python-modules/configobj/default.nix
> @@ -1,19 +1,29 @@
> [...]
>  buildPythonPackage rec {
>    pname = "configobj";
>    version = "5.0.6";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "00h9rcmws03xvdlfni11yb60bz3kxfvsj6dg6nrpzj71f03nbxd2";
> +  src = fetchFromGitHub {

done
