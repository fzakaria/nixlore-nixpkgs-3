From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dependency-injector: init at 3.13.1
Date: Fri, 31 Aug 2018 15:18:33 +0000
Message-ID: <45871.rc214388079@nixpkgs.nixlore.dev>
In-Reply-To: <45871.r151440157@nixpkgs.nixlore.dev>
References: <45871@nixpkgs.nixlore.dev> <45871.r151440157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45871#discussion_r214388079
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dependency_injector/default.nix b/pkgs/development/python-modules/dependency_injector/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  propagatedBuildInputs = [ six ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Dependency injection microframework for Python";
> +    homepage = https://github.com/ets-labs/python-dependency-injector;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ gerschtli ];
> +    platforms = platforms.all;

`platforms` is set automatically
