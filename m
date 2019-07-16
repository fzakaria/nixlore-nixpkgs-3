From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chronograf: init at 1.7.11
Date: Tue, 16 Jul 2019 12:47:57 +0000
Message-ID: <64703.rc303887689@nixpkgs.nixlore.dev>
In-Reply-To: <64703.patch.e1a8b47af3f1@nixpkgs.nixlore.dev>
References: <64703@nixpkgs.nixlore.dev> <64703.patch.e1a8b47af3f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64703#discussion_r303887689
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -17,11 +17,11 @@ let
>    llvmShared = llvm_7.override { enableSharedLibraries = true; };
>  in stdenv.mkDerivation rec {
>    pname = "rustc";
> -  version = "1.35.0";
> +  version = "1.36.0";

The rust upgrade seems unrelated.
