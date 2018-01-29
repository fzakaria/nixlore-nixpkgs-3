From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyprof2calltree: init at 1.4.3
Date: Mon, 29 Jan 2018 11:06:41 +0000
Message-ID: <34379.rc164398949@nixpkgs.nixlore.dev>
In-Reply-To: <34379.patch.92f0defce61c@nixpkgs.nixlore.dev>
References: <34379@nixpkgs.nixlore.dev> <34379.patch.92f0defce61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34379#discussion_r164398949
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyprof2calltree/default.nix b/pkgs/development/python-modules/pyprof2calltree/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Help visualize profiling data from cProfile with kcachegrind and qcachegrind";
> +    homepage = https://pypi.python.org/pypi/pyprof2calltree/;
> +    license = licenses.mit;
> +  };

Would you mind adding yourself as maintainer?
