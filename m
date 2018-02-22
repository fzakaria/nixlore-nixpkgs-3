From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grip: 4.3.2 -> 4.4.0, patch to handle front matter
Date: Thu, 22 Feb 2018 22:38:03 +0000
Message-ID: <35345.rc170116007@nixpkgs.nixlore.dev>
In-Reply-To: <35345.patch.4d2a0cb605a9@nixpkgs.nixlore.dev>
References: <35345@nixpkgs.nixlore.dev> <35345.patch.4d2a0cb605a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35345#discussion_r170116007
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4895,18 +4895,27 @@ in {
>    };
>  
>    grip = buildPythonPackage rec {
> -    version = "4.3.2";
> +    version = "4.4.0";
>      name = "grip-${version}";

`pname`
