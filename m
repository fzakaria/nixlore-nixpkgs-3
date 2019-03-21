From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_8: rc5 -> 8.0.0 release!
Date: Thu, 21 Mar 2019 04:28:58 +0000
Message-ID: <57970.rc267622917@nixpkgs.nixlore.dev>
In-Reply-To: <57970.rc267515255@nixpkgs.nixlore.dev>
References: <57970@nixpkgs.nixlore.dev> <57970.rc267515255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57970#discussion_r267622917
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6899,7 +6900,7 @@ in
>  
>    crossLibcStdenv = overrideCC stdenv
>      (if stdenv.targetPlatform.useLLVM or false
> -     then buildPackages.llvmPackages_7.lldClangNoLibc
> +     then buildPackages.llvmPackages_8.lldClangNoLibc

(dropping this change, can revisit later as you say :))
