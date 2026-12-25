From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Fri, 25 Dec 2026 20:07:29 +0000
Message-ID: <544657.rc5056912065@nixpkgs.nixlore.dev>
In-Reply-To: <544657.patch.8a72ef258f6b@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.patch.8a72ef258f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5056912065
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225200729.YMhsmQoqOPadqm4J0scZl8hSphhxY8blvi-SCxZNlE4@z>

> diff --git a/pkgs/by-name/sc/scroll-unwrapped/package.nix b/pkgs/by-name/sc/scroll-unwrapped/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "dawsers";
> +      repo = "scroll";
> +      rev = finalAttrs.version;
> +      hash = "sha256-nG49it/WSl0q1j8EjB9g16xFbGuJziTtx8/G61GdPik=";
> +    };
> +
> +    patches = [ ];

Why not port `sway-unwrapped`'s patches? They seem important
