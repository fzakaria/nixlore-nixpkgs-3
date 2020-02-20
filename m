From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.pandoc-crossref: downgrade to latest working
Date: Thu, 20 Feb 2020 07:56:10 +0000
Message-ID: <80556.rc381833365@nixpkgs.nixlore.dev>
In-Reply-To: <80556.patch.ab7144c829b0@nixpkgs.nixlore.dev>
References: <80556@nixpkgs.nixlore.dev> <80556.patch.ab7144c829b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80556#discussion_r381833365
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -72,6 +72,7 @@ default-package-overrides:
>    # gi-gdkx11-4.x requires gtk-4.x, which is still under development and
>    # not yet available in Nixpkgs
>    - gi-gdkx11 < 4
> +  - pandoc-crossref ==0.3.4.2

Thanks for changing the location of this.

Could add a comment above this line with why it is added here, and when we can expect to be able to remove it?
