From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zxc: init at v1.1.0
Date: Sat, 19 Dec 2026 07:37:50 +0000
Message-ID: <604449.rc4986840698@nixpkgs.nixlore.dev>
In-Reply-To: <604449.patch.d0c246805364@nixpkgs.nixlore.dev>
References: <604449@nixpkgs.nixlore.dev> <604449.patch.d0c246805364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604449#discussion_r4986840698
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219073750.OgOqEmO5rq1YK9nBOJu8HY9j2ZVr4ShQcXVG_NqWP8M@z>

> diff --git a/pkgs/by-name/zx/zxc/package.nix b/pkgs/by-name/zx/zxc/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  makeWrapper,
> +  less,
> +  gnugrep,
> +  bash,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  testers,
> +  ...

packages don’t have `...` ignores
