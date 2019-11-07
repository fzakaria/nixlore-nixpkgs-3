From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hail: add patches to relax cabal dependencies
Date: Thu, 07 Nov 2019 20:46:16 +0000
Message-ID: <72923.rc343865878@nixpkgs.nixlore.dev>
In-Reply-To: <72923.patch.0b67141f746d@nixpkgs.nixlore.dev>
References: <72923@nixpkgs.nixlore.dev> <72923.patch.0b67141f746d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72923#discussion_r343865878
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1292,4 +1292,22 @@ self: super: {
>    # https://github.com/Happstack/web-routes-th/pull/3
>    web-routes-th = doJailbreak super.web-routes-th;
>  
> +  # Remove for hail > 0.2.0.0

Comments here look good.
