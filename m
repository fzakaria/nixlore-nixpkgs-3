From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix{d,f,t}: migrate to by-name
Date: Mon, 29 Jun 2026 21:44:52 +0000
Message-ID: <534012.rc3494880394@nixpkgs.nixlore.dev>
In-Reply-To: <534012.patch.fb92d250dc0b@nixpkgs.nixlore.dev>
References: <534012@nixpkgs.nixlore.dev> <534012.patch.fb92d250dc0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534012#discussion_r3494880394
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260629214452.JIsmx7mCchsKak05OJ31hSo5TiHe32UkSwFdvXKi6Bs@z>

> diff --git a/pkgs/by-name/ni/nixd/package.nix b/pkgs/by-name/ni/nixd/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    nixf
> +    nixt
> +    llvmPackages.llvm
> +    gtest
> +    boost
> +  ];
> +
> +  mesonBuildType = "release";

This isn't the default?
