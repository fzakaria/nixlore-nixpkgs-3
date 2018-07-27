From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm-packages: fix manpages on darwin
Date: Fri, 27 Jul 2018 23:32:00 +0000
Message-ID: <44164.rc205921321@nixpkgs.nixlore.dev>
In-Reply-To: <44164.rc205902918@nixpkgs.nixlore.dev>
References: <44164@nixpkgs.nixlore.dev> <44164.rc205902918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44164#discussion_r205921321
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

I'm a bit reluctant to do that given the problems it's caused so far. But yes, that's an option.
