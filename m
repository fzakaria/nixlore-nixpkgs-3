From: "norbusan" <norbusan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: use texlive.info snapshot
Date: Wed, 27 Nov 2019 15:32:25 +0000
Message-ID: <74305.rc351354537@nixpkgs.nixlore.dev>
In-Reply-To: <74305.rc351164172@nixpkgs.nixlore.dev>
References: <74305@nixpkgs.nixlore.dev> <74305.rc351164172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74305#discussion_r351354537
X-GitHub-Login: norbusan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -100,11 +100,15 @@ let
> [...]
>  
> -      # Upstream refuses to distribute stable tarballs,
> -      # so we host snapshots on IPFS or on our own servers.
> -      # Common packages should get served from the binary cache anyway.
> -      # See discussions, e.g. https://github.com/NixOS/nixpkgs/issues/24683
> +      # The official tarballs for the current release are constantly receiving
> +      # updates, so we can't use those directly. More stable (but less
> +      # official) hosted snapshots need to be used instead. Ideally, for the

THere are no **official** titles in TeX Live, just Karl and me doing the stuff, and because we have the GPG keys for the release, we are the maintainers, release managers, and whatever comes to your mind. I think "maintainer" is the best expression anyway. Sorry for the confusion. But leave it as you might fits best!
