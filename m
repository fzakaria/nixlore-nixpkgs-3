From: "mgeisler" <mgeisler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pex: 1.2.7 -> 1.4.5
Date: Fri, 24 Aug 2018 14:33:51 +0000
Message-ID: <45497.rc212648597@nixpkgs.nixlore.dev>
In-Reply-To: <45497.rc212547401@nixpkgs.nixlore.dev>
References: <45497@nixpkgs.nixlore.dev> <45497.rc212547401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45497#discussion_r212648597
X-GitHub-Login: mgeisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7620,6 +7620,7 @@ with pkgs;
>  
>    pew = callPackage ../development/tools/pew {};
>    pipenv = callPackage ../development/tools/pipenv {};
> +  pex = callPackage ../development/tools/pex {};

Thanks, I've inserted the package between `pew` and `pipenv` now.
