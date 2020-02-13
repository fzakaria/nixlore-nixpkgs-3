From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bayesian-optimization: init at 1.0.1
Date: Thu, 13 Feb 2020 16:40:02 +0000
Message-ID: <80017.rc378980040@nixpkgs.nixlore.dev>
In-Reply-To: <80017.patch.c03b4b5e3ce2@nixpkgs.nixlore.dev>
References: <80017@nixpkgs.nixlore.dev> <80017.patch.c03b4b5e3ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80017#discussion_r378980040
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bayesian-optimization/default.nix b/pkgs/development/python-modules/bayesian-optimization/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  propagatedBuildInputs = [
> +    scikitlearn
> +    scipy
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Python implementation of global optimization with gaussian processes";
> +    homepage = https://github.com/fmfn/BayesianOptimization;

```suggestion
    homepage = "https://github.com/fmfn/BayesianOptimization";
```
