From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cvxpy: init at 1.0.25
Date: Tue, 18 Feb 2020 19:27:57 +0000
Message-ID: <78898.rc380886091@nixpkgs.nixlore.dev>
In-Reply-To: <78898.rc380782451@nixpkgs.nixlore.dev>
References: <78898@nixpkgs.nixlore.dev> <78898.rc380782451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78898#discussion_r380886091
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, pythonOlder
> +, buildPythonPackage
> +, fetchPypi
> +, cvxopt
> +, ecos
> +, multiprocess
> +, numpy
> +, osqp

Whoops. Waiting on #78883
