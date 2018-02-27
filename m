From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] move python packages owned by makefu into separate folders in python-modules
Date: Tue, 27 Feb 2018 14:22:01 +0000
Message-ID: <35842.rc170936600@nixpkgs.nixlore.dev>
In-Reply-To: <35842.patch.ce8fbda10815@nixpkgs.nixlore.dev>
References: <35842@nixpkgs.nixlore.dev> <35842.patch.ce8fbda10815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35842#discussion_r170936600
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xstatic-bootbox/default.nix b/pkgs/development/python-modules/xstatic-bootbox/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit version pname;
> +    sha256 = "0wks1lsqngn3gvlhzrvaan1zj8w4wr58xi0pfqhrzckbghvvr0gj";
> +  };
> +
> +  meta = with lib;{
> +    homepage = http://bootboxjs.com;
> +    description = "bootboxjs packaged static files for python";

Capitalize, as well for the other descriptions
