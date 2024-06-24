From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-staging: a release set for the staging branch
Date: Mon, 24 Jun 2024 04:26:23 +0000
Message-ID: <43618.rc1650317271@nixpkgs.nixlore.dev>
In-Reply-To: <43618.patch.0a77f5598895@nixpkgs.nixlore.dev>
References: <43618@nixpkgs.nixlore.dev> <43618.patch.0a77f5598895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43618#discussion_r1650317271
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-staging.nix b/pkgs/top-level/release-staging.nix
> @@ -0,0 +1,71 @@
> [...]
> +  vim = all;
> +
> +  llvm = all;
> +
> +  linuxPackages.kernel = linux;
> +
> +  ## Package sets - Here a certain package is chosen simply to test the package set logic
> +

I think binaries like these should be included, unless they are already.

1. `coreutils`
2. `binutils`
