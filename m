From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.3.0 -> 0.4.0
Date: Tue, 09 Apr 2019 06:37:35 +0000
Message-ID: <59198.rc273343287@nixpkgs.nixlore.dev>
In-Reply-To: <59198.patch.1a8328b12685@nixpkgs.nixlore.dev>
References: <59198@nixpkgs.nixlore.dev> <59198.patch.1a8328b12685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59198#discussion_r273343287
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -1,23 +1,19 @@
> [...]
> +    sha256 = "1cq6cc5pvybz9kn3y0j5gskkjq88hkmmcsva54mfzpcc65l3pv6p";
>    };
>  
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ llvmPackages.clang-unwrapped llvmPackages.llvm libxml2 zlib ];
>  
> -  cmakeFlags = [
> -    "-DCMAKE_BUILD_TYPE=Release"

No more release?
