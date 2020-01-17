From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Fri, 17 Jan 2020 00:47:09 +0000
Message-ID: <76349.rc367721787@nixpkgs.nixlore.dev>
In-Reply-To: <76349.patch.7d67db391991@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.patch.7d67db391991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r367721787
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -22,6 +22,8 @@ with pkgs;
>    cc-wrapper-libcxx-7 = callPackage ./cc-wrapper { stdenv = llvmPackages_7.libcxxStdenv; };
>    stdenv-inputs = callPackage ./stdenv-inputs { };
>  
> +  haskell-shellFor = callPackage ./haskell-shellFor { };

It looks like this file doesn't exist yet in this PR?  Was this an oversight?  Or is it still being written?
