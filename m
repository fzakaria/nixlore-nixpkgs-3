From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates]: Fix ghcide
Date: Mon, 04 May 2020 13:33:20 +0000
Message-ID: <86765.rc419438797@nixpkgs.nixlore.dev>
In-Reply-To: <86765.rc419395227@nixpkgs.nixlore.dev>
References: <86765@nixpkgs.nixlore.dev> <86765.rc419395227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86765#discussion_r419438797
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -97368,8 +97368,6 @@ self: {
>         ];
>         description = "The core of an IDE";
>         license = stdenv.lib.licenses.asl20;
> -       hydraPlatforms = stdenv.lib.platforms.none;
> -       broken = true;

Okay, I uploaded a new version without any changes to `haskell-packages.nix`.

But now you can‘t test it …
