From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: rc5 -> release
Date: Wed, 25 Mar 2020 11:14:13 +0000
Message-ID: <83350.rc397776115@nixpkgs.nixlore.dev>
In-Reply-To: <83350.rc397762050@nixpkgs.nixlore.dev>
References: <83350@nixpkgs.nixlore.dev> <83350.rc397762050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83350#discussion_r397776115
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
> @@ -6,15 +6,14 @@
>  
>  let
>    release_version = "10.0.0";
> -  candidate = "rc5";
> -  version = "10.0.0${candidate}"; # differentiating these is important for rc's
> +  version = release_version; # differentiating these is important for rc's

Added it into the commit, it's a lot clearer what is meant this way. Thanks!
