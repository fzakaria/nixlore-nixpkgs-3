From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.stack: enableSharedExecutables = false;
Date: Thu, 03 Nov 2016 19:37:48 +0000
Message-ID: <20133.rc86425991@nixpkgs.nixlore.dev>
In-Reply-To: <20133.patch.9c2b446ca4ee@nixpkgs.nixlore.dev>
References: <20133@nixpkgs.nixlore.dev> <20133.patch.9c2b446ca4ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20133#discussion_r86425991
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -157140,6 +157140,7 @@ self: {
>           QuickCheck resourcet retry smallcheck store template-haskell
>           temporary text th-reify-many transformers vector
>         ];
> +       enableSharedExecutables = false;

this is the only actual change, the rest is just automatic trailing whitespace removal (feel free to disregard it of course)
