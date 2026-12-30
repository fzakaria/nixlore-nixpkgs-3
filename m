From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 10.9 -> 10.10
Date: Wed, 30 Dec 2026 03:21:55 +0000
Message-ID: <597062.rc5093890662@nixpkgs.nixlore.dev>
In-Reply-To: <597062.rc5092091731@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev> <597062.rc5092091731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062#discussion_r5093890662
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
> @@ -129,61 +102,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # Arch patch to deal with new warning in highs-1.16
>      (fetchpatch2 {
> -      name = "maxima-5.49-update.patch";
> -      url = "https://raw.githubusercontent.com/void-linux/void-packages/f8951eacbdc6538af3330d17d5587a0c208ab349/srcpkgs/sagemath/patches/40679-Update_to_maxima_5.49.patch";
> -      hash = "sha256-n6YSVNomLM7f5kRAGzhijag8QnlXxKJz9RHFLVtZpdk=";
> +      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/sagemath/-/raw/328483f581871f59ecb9e4e38b15199aab1fd960/highs-1.16.patch";
> +      hash = "sha256-41JUbjEIPV8MrCrf3k5ceBKfomeacDPqppbth5eE69U=";
>      })

Written in order :sweat_smile:
