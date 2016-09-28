From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Wed, 28 Sep 2016 06:42:03 +0000
Message-ID: <19023.rc80851418@nixpkgs.nixlore.dev>
In-Reply-To: <19023.r1875043@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev> <19023.r1875043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#discussion_r80851418
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -29468,4 +29468,97 @@ in modules // {
> [...]
> +    src = pkgs.fetchFromGitHub {
> +      owner = "projectcalico";
> +      repo = "calico";
> +      rev = "${version}";
> +      sha256 = "1n7jijx05gys831acw41mwp5yfjlcjfvs80v58r7m18zvjddclys";
> +    };
> +
> +    doCheck = false;

sam here
