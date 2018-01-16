From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.nimfa: init at 1.3.1
Date: Tue, 16 Jan 2018 23:58:10 +0000
Message-ID: <33918.rc161923026@nixpkgs.nixlore.dev>
In-Reply-To: <33918.rc161718096@nixpkgs.nixlore.dev>
References: <33918@nixpkgs.nixlore.dev> <33918.rc161718096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33918#discussion_r161923026
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimfa/default.nix b/pkgs/development/python-modules/nimfa/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, numpy
> +, scipy
> +, matplotlib
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

`buildPythonPackage` will automatically set the name according to `pname` and `version`.
