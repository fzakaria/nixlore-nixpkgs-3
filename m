From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] pygccxml + castxml + pybindgen
Date: Tue, 17 Oct 2017 11:44:01 +0000
Message-ID: <30473.rc145104322@nixpkgs.nixlore.dev>
In-Reply-To: <30473.rc145078448@nixpkgs.nixlore.dev>
References: <30473@nixpkgs.nixlore.dev> <30473.rc145078448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30473#discussion_r145104322
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/7.4.2-binary.nix b/pkgs/development/compilers/ghc/7.4.2-binary.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>      # GHC has dtrace probes, which causes ld to try to open /usr/lib/libdtrace.dylib
>      # during linking
>      stdenv.lib.optionalString stdenv.isDarwin ''
> -      export NIX_LDFLAGS+=" -no_dtrace_dof"
> +      export NIX_LDFLgGS+=" -no_dtrace_dof"

I switch between 3 different keyboards a day and sometimes I make mistakes. Will fix
