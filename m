From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 14:38:33 +0000
Message-ID: <531657.rc3421623754@nixpkgs.nixlore.dev>
In-Reply-To: <531657.rc3421429403@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.rc3421429403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3421623754
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616143833.OOJAb-BZT7Zp6R_Q9M_qrETrbcHqHos6oR74vDY5Iiw@z>

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -520,6 +525,96 @@ Version 3 is the minimum supported value. Versions 1 and 2 were removed in the 2
> [...]
> +
> +Here is an example:
> +
> +```nix
> +{
> +  fetchPnpmCache,
> +  nodejs,
> +  pnpm, # Optionally, use a pinned version if needed

While pinning pnpm will not affect the FOD at all, as its completely independent here, I do agree that pinning is beneficial, at least in the context of nixpkgs.
