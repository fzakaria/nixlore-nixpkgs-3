From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm-packages: fix manpages on darwin
Date: Fri, 27 Jul 2018 21:58:19 +0000
Message-ID: <44164.rc205909542@nixpkgs.nixlore.dev>
In-Reply-To: <44164.rc205902918@nixpkgs.nixlore.dev>
References: <44164@nixpkgs.nixlore.dev> <44164.rc205902918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44164#discussion_r205909542
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6213,6 +6213,7 @@ with pkgs;
>    };
>  
>    clang = llvmPackages.clang;
> +  clang-manpages = llvmPackages.clang-manpages;

clang and clang-manpages are 2 separate packages.
