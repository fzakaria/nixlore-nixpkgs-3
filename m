From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pysnooper: init at 0.3.0
Date: Fri, 26 Apr 2019 17:49:38 +0000
Message-ID: <60228.rc279045121@nixpkgs.nixlore.dev>
In-Reply-To: <60228.patch.d76c8d915072@nixpkgs.nixlore.dev>
References: <60228@nixpkgs.nixlore.dev> <60228.patch.d76c8d915072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60228#discussion_r279045121
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5388,6 +5388,10 @@ in {
>  
>    pysensors = callPackage ../development/python-modules/pysensors { };
>  
> +  python_toolbox = callPackage ../development/python-modules/python_toolbox { };

```suggestion
  python-toolbox = callPackage ../development/python-modules/python-toolbox { };
```
See https://nixos.org/nixpkgs/manual/#contributing.
