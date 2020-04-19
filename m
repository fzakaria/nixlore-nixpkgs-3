From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.085.1 -> 2.091.1
Date: Sun, 19 Apr 2020 13:12:12 +0000
Message-ID: <82694.rc410902116@nixpkgs.nixlore.dev>
In-Reply-To: <82694.rc410703900@nixpkgs.nixlore.dev>
References: <82694@nixpkgs.nixlore.dev> <82694.rc410703900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82694#discussion_r410902116
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2923,6 +2923,7 @@ in
>  
>    dleyna-server = callPackage ../development/libraries/dleyna-server { };
>  
> +  dmdBootstrap = callPackage ../development/compilers/dmd/bootstrap.nix { };

removed.
