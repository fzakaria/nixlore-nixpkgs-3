From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 14:39:24 +0000
Message-ID: <531657.rc3421630257@nixpkgs.nixlore.dev>
In-Reply-To: <531657.rc3421314010@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.rc3421314010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3421630257
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616143924.pCGhyw44xLvSjdM3-86bmrDxNv75c1N-8xkJLbtxwck@z>

> diff --git a/pkgs/build-support/node/fetch-pnpm-cache/pnpm-cache-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-cache/pnpm-cache-config-hook.sh
> @@ -0,0 +1,77 @@
> [...]
> +    popd
> +
> +    echo "Found 'pnpm' with version '$pnpmVersion'"
> +
> +    export npm_config_arch="@npmArch@"
> +    export pnpm_config_arch="@npmArch@"
> +    export npm_config_platform="@npmPlatform@"
> +    export pnpm_config_platform="@npmPlatform@"

OK, I'm just thinking of those node warning that have been yapping for a bit about removal.
