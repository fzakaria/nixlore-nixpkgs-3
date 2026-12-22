From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 22 Dec 2026 16:36:05 +0000
Message-ID: <531657.rc5020498775@nixpkgs.nixlore.dev>
In-Reply-To: <531657.patch.d8ee01a6988a@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.patch.d8ee01a6988a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r5020498775
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222163605.rxGU4uYlud9Rl_NaP3LO7LRjeAWoa3cj76lG7Dlcx1g@z>

> diff --git a/pkgs/by-name/pn/pnpm-mirror/package.nix b/pkgs/by-name/pn/pnpm-mirror/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  nodejs-slim,
> +  tests,
> +}:
> +buildNpmPackage {
> +  pname = "pnpm-mirror";
> +  version = "0-unstable-2026-11-01";

Not a blocker whatsoever, but it'd be great to have proper releases. We can do that after this is merged.

And I agree that the project can stay on your user for now, and we can move it afterwards.
