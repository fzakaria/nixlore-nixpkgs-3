From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Wed, 28 Sep 2016 06:45:26 +0000
Message-ID: <19023.rc80851692@nixpkgs.nixlore.dev>
In-Reply-To: <19023.r1875043@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev> <19023.r1875043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#discussion_r80851692
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -29468,4 +29468,97 @@ in modules // {
> [...]
> +    version = "0.0.14";
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/p/prometheus_client/${name}.tar.gz";
> +      sha256 = "023ixcnrdac378jh3z36ni8a5rrrvk0g67m15r01870j8wfxgj1l";
> +    };
> +
> +    doCheck = false;

please comment why
