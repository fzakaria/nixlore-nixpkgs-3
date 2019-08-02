From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Fri, 02 Aug 2019 12:49:28 +0000
Message-ID: <65724.rc310115401@nixpkgs.nixlore.dev>
In-Reply-To: <65724.rc309807069@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev> <65724.rc309807069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#discussion_r310115401
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    pkgconfig
> +    cargo
> +    rustc
> +    git
> +    llvmPackages.libclang
> +    llvmPackages.clang
> +  ];
> +  checkInputs = []

Fixed.
