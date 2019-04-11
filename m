From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpl: init at 2.3
Date: Thu, 11 Apr 2019 03:06:12 +0000
Message-ID: <59281.rc274243582@nixpkgs.nixlore.dev>
In-Reply-To: <59281.patch.f0c51d18ac2d@nixpkgs.nixlore.dev>
References: <59281@nixpkgs.nixlore.dev> <59281.patch.f0c51d18ac2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59281#discussion_r274243582
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hpl/default.nix b/pkgs/tools/misc/hpl/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    install -D testing/ptest/HPL.dat $out/share/hpl/HPL.dat
> +  '';
> +
> +  buildInputs = [ openblasCompat mpi ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Portable Implementation of the Linpack Benchmark for Distributed-Memory Computers";
> +    homepage = "http://www.netlib.org/benchmark/hpl/";

No quotes required.
