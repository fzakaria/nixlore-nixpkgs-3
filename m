From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/treewide: reword meta prose
Date: Thu, 22 Oct 2026 19:53:11 +0000
Message-ID: <576829.rc4352853008@nixpkgs.nixlore.dev>
In-Reply-To: <576829.patch.e63fd3569cc1@nixpkgs.nixlore.dev>
References: <576829@nixpkgs.nixlore.dev> <576829.patch.e63fd3569cc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576829#discussion_r4352853008
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022195311.sN3PEXzvxmDoqHDkRK6KmaMvl0LEoe-4P5Rn6uzJRNo@z>

> diff --git a/doc/build-helpers/images/makediskimage.section.md b/doc/build-helpers/images/makediskimage.section.md
> @@ -15,7 +15,7 @@ NixOS tests also use this function when preparing the VM. The `cptofs` method is
>  ## Features {#sec-make-disk-image-features}
> 
>  For reference, read the function signature source code for documentation on arguments: <https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-disk-image.nix>.
> -Features are separated in various sections depending on if you opt for a Nix-store only image or a full NixOS image.
> +Some features apply only to a Nix-store only image, others only to a full NixOS image.

"apply only to a Nix-store only image" reads strange with the repeated "only", perhaps if "Nix-store-only" were hyphenated it would read better? Or
```suggestion
Some features only apply to a Nix-store–only image, while others only apply to a full NixOS image.
```
