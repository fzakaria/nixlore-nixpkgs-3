From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-generate: init at 0.3.0
Date: Wed, 03 Jul 2019 20:03:05 +0000
Message-ID: <64245.rc300132972@nixpkgs.nixlore.dev>
In-Reply-To: <64245.rc300099498@nixpkgs.nixlore.dev>
References: <64245@nixpkgs.nixlore.dev> <64245.rc300099498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64245#discussion_r300132972
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-generate/default.nix b/pkgs/development/tools/rust/cargo-generate/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ashleygwilliams";
> +    repo = "cargo-generate";
> +    rev = "v${version}";
> +    sha256 = "0n6na6xq4bvs9hc7vc86qqmlrkv824qdmja27b21l2wz3l77r4jb";
> +  };
> +
> +  cargoSha256 = "1y15m2kb2rcrycdrh3ma13kvs23xgcy7zyzy8ap3j1ncd4f99z2i";

I did copy it and then changed it on `nix-build` error so I assume you're right thanks!
