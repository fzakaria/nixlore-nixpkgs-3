From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yowsup: 2.5.2 -> 2.5.7
Date: Fri, 04 May 2018 07:02:52 +0000
Message-ID: <39926.rc186002448@nixpkgs.nixlore.dev>
In-Reply-To: <39926.patch.cf50edf58385@nixpkgs.nixlore.dev>
References: <39926@nixpkgs.nixlore.dev> <39926.patch.cf50edf58385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39926#discussion_r186002448
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yowsup/default.nix b/pkgs/development/python-modules/yowsup/default.nix
> @@ -3,9 +3,8 @@
> [...]
>  buildPythonPackage rec {
> -  name = "${pname}-${version}";
>    pname = "yowsup";
> -  version = "2.5.2";
> +  version = "2.5.7";
>  
>    # python2 is currently incompatible with yowsup:
>    # https://github.com/tgalal/yowsup/issues/2325#issuecomment-343516519

Could you please update this message so it mentions the six==1.11 incompatibility?
