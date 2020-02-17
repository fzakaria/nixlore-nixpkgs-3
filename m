From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bayesian-optimization: init at 1.0.1
Date: Mon, 17 Feb 2020 08:36:06 +0000
Message-ID: <80017.rc380042292@nixpkgs.nixlore.dev>
In-Reply-To: <80017.rc379740664@nixpkgs.nixlore.dev>
References: <80017@nixpkgs.nixlore.dev> <80017.rc379740664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80017#discussion_r380042292
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bayesian-optimization/default.nix b/pkgs/development/python-modules/bayesian-optimization/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  checkPhase = ''
> +    pytest \
> +      tests/test_acceptance.py \
> +      tests/test_observer.py \
> +      tests/test_util.py \
> +      tests/test_bayesian_optimization.py \
> +      tests/test_queue.py \
> +      tests/test_target_space.py

Fixed. Thanks.
