From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 10 Nov 2017 10:47:19 +0000
Message-ID: <31150.rc150204848@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc150198759@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc150198759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150204848
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
> @@ -0,0 +1,536 @@
> [...]
> +      inherit dependencies buildDependencies features release verbose;
> +    };
> +    redox_termios_0_1_1_ = { dependencies?[], buildDependencies?[], features?[] }: mkRustCrate {
> +      crateName = "redox_termios";
> +      version = "0.1.1";
> +      sha256 = "04s6yyzjca552hdaqlvqhp3vw0zqbc304md5czyd3axh56iry8wh";
> +      libPath = "src/lib.rs";
> +      libName = "redox_termios";

This is indeed done in the latest version, I've just published it on crates.io, will update soon.
