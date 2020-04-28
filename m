From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fverb: init at unstable-2020-06-09
Date: Tue, 28 Apr 2020 21:23:47 +0000
Message-ID: <85776.rc416931835@nixpkgs.nixlore.dev>
In-Reply-To: <85776.patch.c3cb2cac554b@nixpkgs.nixlore.dev>
References: <85776@nixpkgs.nixlore.dev> <85776.patch.c3cb2cac554b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85776#discussion_r416931835
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1809,6 +1809,8 @@ in
>  
>    futhark = haskell.lib.justStaticExecutables haskellPackages.futhark;
>  
> +  fverb = callPackage ../applications/audio/fverb { };

Is this in the right section of ``all-packages.nix``? This seems fairly high up, I know there's more ``f...`` packages farther down.
