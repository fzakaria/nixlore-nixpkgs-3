From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_10: rc3 -> rc4 -> rc5, polly enabled by default
Date: Thu, 19 Mar 2020 09:49:55 +0000
Message-ID: <82781.rc394904117@nixpkgs.nixlore.dev>
In-Reply-To: <82781.rc394315732@nixpkgs.nixlore.dev>
References: <82781@nixpkgs.nixlore.dev> <82781.rc394315732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82781#discussion_r394904117
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/clang/default.nix b/pkgs/development/compilers/llvm/10/clang/default.nix
> @@ -8,7 +8,7 @@ let
>      pname = "clang";
>      inherit version;
>  
> -    src = fetch "clang" "1w7ixr16a9f0g5kv4irvhwq973wn0d418kb0p9rabyfscm05wfmq";
> +    src = fetch "clang" "19y2nii0rqq8hf657d331s8rmpddlm5wvcznhdwxkymd0fd5l7vm";

I changed the comment to `10.0.0 only, this should be present in 10.0.1`, since this is not rc-specific.
