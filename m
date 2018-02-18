From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 3.1.1 -> 4.0.3
Date: Sun, 18 Feb 2018 19:25:14 +0000
Message-ID: <34893.rc168962412@nixpkgs.nixlore.dev>
In-Reply-To: <34893.patch.c275c3dc3039@nixpkgs.nixlore.dev>
References: <34893@nixpkgs.nixlore.dev> <34893.patch.c275c3dc3039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34893#discussion_r168962412
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -53,48 +55,48 @@ let
> [...]
> -      sha256 = "1d1ldk7ckqn4mhmdhsx2zrmsd6jfxzgdywn2pki7limk979hcwjc";
> +      sha256 = "0s7yc5gsbd96a4bs8c6q24dyfjm4xhcr2nzhl2ics8dmi60j15s4";
>      };
>      libdispatch = fetch {
>        repo = "swift-corelibs-libdispatch";
> -      sha256 = "0ckjg41fjak06i532azhryckjq64fkxzsal4svf5v4s8n9mkq2sg";
> +      sha256 = "0x8zzq3shhvmhq4sbhaaa0ddiv3nw347pz6ayym6jyzq7j9n15ia";
>        fetchSubmodules = true;

nit: No longer need to fetch submodules, doesn't change hash though:
https://github.com/apple/swift-corelibs-libdispatch/commit/703b1d5bbc663a219207bef7aeaa770933344d54
