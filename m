From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_10: rc3 -> rc4 -> rc5, polly enabled by default
Date: Wed, 18 Mar 2020 12:40:26 +0000
Message-ID: <82781.rc394315732@nixpkgs.nixlore.dev>
In-Reply-To: <82781.patch.cdee144dfc0d@nixpkgs.nixlore.dev>
References: <82781@nixpkgs.nixlore.dev> <82781.patch.cdee144dfc0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82781#discussion_r394315732
X-GitHub-Login: ggreif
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

in line 39: `# 10.0.0rc3-only` --> `# 10.0.0rc4-only`
