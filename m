From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catfish: 1.4.2 -> 1.4.4
Date: Mon, 12 Feb 2018 17:59:58 +0000
Message-ID: <34899.rc167636962@nixpkgs.nixlore.dev>
In-Reply-To: <34899.patch.23e0d7de52f5@nixpkgs.nixlore.dev>
References: <34899@nixpkgs.nixlore.dev> <34899.patch.23e0d7de52f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34899#discussion_r167636962
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/search/catfish/default.nix b/pkgs/applications/search/catfish/default.nix
> @@ -3,13 +3,13 @@
>  
>  pythonPackages.buildPythonApplication rec {
>    majorver = "1.4";
> -  minorver = "2";
> +  minorver = "4";
>    version = "${majorver}.${minorver}";
>    name = "catfish-${version}";

Please get rif of the `name` here and only specify `pname`.
