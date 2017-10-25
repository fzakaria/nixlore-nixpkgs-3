From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] gutenberg: init at v0.2.1
Date: Wed, 25 Oct 2017 08:17:20 +0000
Message-ID: <30737.rc146783395@nixpkgs.nixlore.dev>
In-Reply-To: <30737.patch.c599665e2228@nixpkgs.nixlore.dev>
References: <30737@nixpkgs.nixlore.dev> <30737.patch.c599665e2228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30737#discussion_r146783395
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gutenberg/default.nix b/pkgs/applications/misc/gutenberg/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "gutenberg";
> +    rev = "v${version}";
> +    sha256 = "0mc9wxwv8lk4l2yghqfvgv25bb2mly7dllfm31gm94kpmm4kkh8k";
> +  };
> +
> +  cargoSha256 = "0mjxyfx923ynxjanc3qp24w7rg44gk2z4fnfwzkqza40r02nfwnf";
> +
> +  buildInputs = [ cmake ];

cmake is a nativeBuildInput
