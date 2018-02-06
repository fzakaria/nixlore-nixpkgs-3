From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonnet: Init at 2.3.0
Date: Tue, 06 Feb 2018 08:45:44 +0000
Message-ID: <34647.rc166220298@nixpkgs.nixlore.dev>
In-Reply-To: <34647.patch.1d1209381a04@nixpkgs.nixlore.dev>
References: <34647@nixpkgs.nixlore.dev> <34647.patch.1d1209381a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34647#discussion_r166220298
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14941,6 +14941,72 @@ in {
> [...]
>    };
>  
> +  pythonnet = buildPythonPackage rec {
> +    name = "pythonnet-${version}";
> +    version = "2.3.0";
> +
> +
> +    src = pkgs.fetchurl {

`fetchPypi`
