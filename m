From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.quandl: 3.4.8 -> 3.5.0
Date: Thu, 26 Mar 2020 19:25:52 +0000
Message-ID: <83372.rc398834976@nixpkgs.nixlore.dev>
In-Reply-To: <83372.rc398760617@nixpkgs.nixlore.dev>
References: <83372@nixpkgs.nixlore.dev> <83372.rc398760617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83372#discussion_r398834976
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quandl/default.nix b/pkgs/development/python-modules/quandl/default.nix
> @@ -10,12 +10,12 @@
>  
>  buildPythonPackage rec {
>    pname = "quandl";
> -  version = "3.4.8";
> +  version = "3.5.0";

Using isPy3k b/c minimal diff, isPy27 not present.
