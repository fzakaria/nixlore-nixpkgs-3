From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conan: 1.6.0 -> 1.11.2
Date: Wed, 09 Jan 2019 11:04:33 +0000
Message-ID: <53380.rc246341847@nixpkgs.nixlore.dev>
In-Reply-To: <53380.patch.efe4a6d205cd@nixpkgs.nixlore.dev>
References: <53380@nixpkgs.nixlore.dev> <53380.patch.efe4a6d205cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53380#discussion_r246341847
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -1,54 +1,46 @@
> [...]
> -
> -  # Bump PyYAML to 3.13
> -  patches = fetchpatch {
> -    url = https://github.com/conan-io/conan/commit/9d3d7a5c6e89b3aa321735557e5ad3397bb80568.patch;
> -    sha256 = "1qdy6zj3ypl1bp9872mzaqg1gwigqldxb1glvrkq3p4za62p546k";
> +    sha256 = "0b4r9n6541jjp2lsdzc1nc6mk1a953w0d4ynjss3ns7pp89y4nd4";
>    };
> -

Nitpick: leave the whitespace here.
