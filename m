From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluespec: init at unstable-2020.02.07
Date: Sat, 08 Feb 2020 20:45:17 +0000
Message-ID: <79468.rc376733279@nixpkgs.nixlore.dev>
In-Reply-To: <79468.rc376646979@nixpkgs.nixlore.dev>
References: <79468@nixpkgs.nixlore.dev> <79468.rc376646979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79468#discussion_r376733279
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7787,6 +7787,8 @@ in
>  
>    binaryen = callPackage ../development/compilers/binaryen { };
>  
> +  bluespec-bsc = callPackage ../development/compilers/bluespec-bsc { };

`bsc` is already taken in `all-packages.nix` anyways. So works for me.

If a second implementation pops up, let's revisit this ;-)
