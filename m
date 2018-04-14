From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.isort: 4.2.5 -> 4.3.4
Date: Sat, 14 Apr 2018 17:47:45 +0000
Message-ID: <36426.rc181558813@nixpkgs.nixlore.dev>
In-Reply-To: <36426.patch.42d11feae80f@nixpkgs.nixlore.dev>
References: <36426@nixpkgs.nixlore.dev> <36426.patch.42d11feae80f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36426#discussion_r181558813
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8977,13 +8977,13 @@ in {
>    isort = buildPythonPackage rec {
>      name = "${pname}-${version}";
>      pname = "isort";
> -    version = "4.2.5";
> +    version = "4.3.4";
>      src = pkgs.fetchurl {

Please use `fetchPypi` instead
