From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove composableDerivation, closes #18763
Date: Sat, 04 Aug 2018 15:10:22 +0000
Message-ID: <44116.rc207711091@nixpkgs.nixlore.dev>
In-Reply-To: <44116.patch.d021f001eca0@nixpkgs.nixlore.dev>
References: <44116@nixpkgs.nixlore.dev> <44116.patch.d021f001eca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44116#discussion_r207711091
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/deprecated.nix b/lib/deprecated.nix
> @@ -285,7 +217,7 @@ rec {
>    # };
>    # will result in
>    # { mergeAttrsBy = [...]; buildInputs = [ a b c d ]; }
> -  # is used by prepareDerivationArgs, defaultOverridableDelayableArgs and can be used when composing using
> +  # is used by prepareDerivationArgs and can be used when composing using

`prepareDerivationArgs` is removed as well
