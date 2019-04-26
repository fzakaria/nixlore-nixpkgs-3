From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pysnooper: init at 0.3.0
Date: Fri, 26 Apr 2019 17:51:58 +0000
Message-ID: <60228.rc279045925@nixpkgs.nixlore.dev>
In-Reply-To: <60228.r231283086@nixpkgs.nixlore.dev>
References: <60228@nixpkgs.nixlore.dev> <60228.r231283086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60228#discussion_r279045925
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python_toolbox/default.nix b/pkgs/development/python-modules/python_toolbox/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    docutils
> +    nose
> +  ];
> +
> +  meta = with lib; {
> +    description = "100+ helper tools for Python development";

How about
```suggestion
    description = "Tools for testing PySnooper";
```
