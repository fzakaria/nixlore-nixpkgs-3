From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Wed, 28 Sep 2016 06:41:14 +0000
Message-ID: <19023.rc80851329@nixpkgs.nixlore.dev>
In-Reply-To: <19023.r1875043@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev> <19023.r1875043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#discussion_r80851329
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -29468,4 +29468,97 @@ in modules // {
> [...]
> +
> +    src = pkgs.fetchFromGitHub {
> +      owner = "projectcalico";
> +      repo = "libcalico";
> +      rev = "v${version}";
> +      sha256 = "0yxmdislw07wnv29xh81lp3d7gkq7176wa4ip91jpxsq5kiskga9";
> +    };
> +

if you disable tests, please put a comment explaining why.
