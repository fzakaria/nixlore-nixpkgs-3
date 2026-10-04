From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sun, 04 Oct 2026 04:04:03 +0000
Message-ID: <432526.rc4176071303@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.0369a0c7c432@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.0369a0c7c432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r4176071303
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004040403.cCbxMLionMBJhGIMJHo96_3GWc3Q47QsujE96wCto-8@z>

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +
> +    python3
> +

Clean up the formatting please.
