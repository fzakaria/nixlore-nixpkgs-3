From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/treewide: reword meta prose
Date: Wed, 30 Dec 2026 10:43:40 +0000
Message-ID: <576829.rc5097062648@nixpkgs.nixlore.dev>
In-Reply-To: <576829.patch.e63fd3569cc1@nixpkgs.nixlore.dev>
References: <576829@nixpkgs.nixlore.dev> <576829.patch.e63fd3569cc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576829#discussion_r5097062648
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -963,7 +963,7 @@ However, `fetchFromBitbucket` will automatically switch to using `fetchgit` and
>  - `sparseCheckout` contains any entries (is a non-empty list)
>  - `rootDir` is set to a non-empty string
>  
> -When `fetchgit` is used, refer to the `fetchgit` section for documentation of its available options.
> +When `fetchgit` is used, see [`fetchgit`](#fetchgit) for its available options.

I think this can be removed here.
