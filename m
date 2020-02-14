From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bayesian-optimization: init at 1.0.1
Date: Fri, 14 Feb 2020 10:21:23 +0000
Message-ID: <80017.rc379353556@nixpkgs.nixlore.dev>
In-Reply-To: <80017.rc379275759@nixpkgs.nixlore.dev>
References: <80017@nixpkgs.nixlore.dev> <80017.rc379275759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80017#discussion_r379353556
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bayesian-optimization/default.nix b/pkgs/development/python-modules/bayesian-optimization/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "bayesian-optimization";
> +  version = "1.0.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0j0cwicq6y4bbhpgwppay4cnv347zdmw2lk9k4gl7zn3pl6kkfmp";
> +  };

Fetching from github solves the problem. Thanks.
