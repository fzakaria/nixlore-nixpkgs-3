From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Fri, 01 Mar 2019 03:37:49 +0000
Message-ID: <56555.rc261470543@nixpkgs.nixlore.dev>
In-Reply-To: <56555.r209415935@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.r209415935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r261470543
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/web.nix b/pkgs/os-specific/linux/musl/web.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "jfbastien";
> +    repo = "musl";
> +    rev = "16d3d3825b4bd125244e43826fb0f0da79a1a4ad";
> +    sha256 = "1lqdi3702ibscvzk5vrcai9g1x6dczwgq3isn2a17yv8san01rlw";
> +  };
> +

We had a fork of this. Might wanna check it for necessary changes
