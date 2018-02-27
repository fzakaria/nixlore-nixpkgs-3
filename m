From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] move python packages owned by makefu into separate folders in python-modules
Date: Tue, 27 Feb 2018 22:36:05 +0000
Message-ID: <35842.rc171090314@nixpkgs.nixlore.dev>
In-Reply-To: <35842.patch.ce8fbda10815@nixpkgs.nixlore.dev>
References: <35842@nixpkgs.nixlore.dev> <35842.patch.ce8fbda10815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35842#discussion_r171090314
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xstatic-bootbox/default.nix b/pkgs/development/python-modules/xstatic-bootbox/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "4.3.0.1";
> +
> +  src = fetchPypi {
> +    inherit version pname;
> +    sha256 = "0wks1lsqngn3gvlhzrvaan1zj8w4wr58xi0pfqhrzckbghvvr0gj";
> +  };
> +
> +  doCheck = false;

`# no tests implemented` (for the other packages as well)
