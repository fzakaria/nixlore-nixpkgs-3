From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Thu, 16 Jan 2020 03:07:56 +0000
Message-ID: <76349.rc367211607@nixpkgs.nixlore.dev>
In-Reply-To: <76349.rc367065501@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.rc367065501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r367211607
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -22,6 +22,8 @@ with pkgs;
>    cc-wrapper-libcxx-7 = callPackage ./cc-wrapper { stdenv = llvmPackages_7.libcxxStdenv; };
>    stdenv-inputs = callPackage ./stdenv-inputs { };
>  
> +  haskell = callPackage ./haskell { };

oh thanks
