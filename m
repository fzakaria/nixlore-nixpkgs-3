From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.seaborn: use v0.9.1 for python 2
Date: Sun, 23 Feb 2020 08:06:56 +0000
Message-ID: <80832.rc382974460@nixpkgs.nixlore.dev>
In-Reply-To: <80832.rc382973732@nixpkgs.nixlore.dev>
References: <80832@nixpkgs.nixlore.dev> <80832.rc382973732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80832#discussion_r382974460
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seaborn/0.9.1.nix b/pkgs/development/python-modules/seaborn/0.9.1.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # Computationally very demanding tests
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Statisitical data visualization";
> +    homepage = "http://stanford.edu/~mwaskom/software/seaborn/";
> +    license = with lib.licenses; [ bsd3 ];
> +    maintainers = with lib.maintainers; [ fridh ];

Oops :) Should I remove you from maintainers in new PR or in backport?
