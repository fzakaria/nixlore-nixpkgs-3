From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set major updates
Date: Mon, 12 Nov 2018 12:54:38 +0000
Message-ID: <49741.rc232646201@nixpkgs.nixlore.dev>
In-Reply-To: <49741@nixpkgs.nixlore.dev>
References: <49741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49741#discussion_r232646201
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -25,7 +25,7 @@
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "sphinx";
> +  pname = "Sphinx";

@Synthetica9 Was there a particular reason for the change? It causes sphinx to fail to build so I reverted d2e6608.
