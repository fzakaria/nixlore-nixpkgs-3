From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluespec: init at unstable-2020.02.07
Date: Fri, 07 Feb 2020 23:00:18 +0000
Message-ID: <79468.rc376646979@nixpkgs.nixlore.dev>
In-Reply-To: <79468.patch.c9ea6afe067b@nixpkgs.nixlore.dev>
References: <79468@nixpkgs.nixlore.dev> <79468.patch.c9ea6afe067b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79468#discussion_r376646979
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7787,6 +7787,8 @@ in
>  
>    binaryen = callPackage ../development/compilers/binaryen { };
>  
> +  bluespec-bsc = callPackage ../development/compilers/bluespec-bsc { };

`s/bluespec-bsc/bluespec/`, imo
