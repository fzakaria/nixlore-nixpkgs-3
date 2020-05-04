From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates]: Fix ghcide
Date: Mon, 04 May 2020 12:22:07 +0000
Message-ID: <86765.rc419395227@nixpkgs.nixlore.dev>
In-Reply-To: <86765@nixpkgs.nixlore.dev>
References: <86765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86765#discussion_r419395227
X-GitHub-Login: cdepillabout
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

When you're sending a PR to `haskell-updates`, can you be sure not to edit the `hackage-packages.nix` file?

This is to reduce merge conflicts when it is updated automatically.

This post has a couple small pieces of advice when sending PRs to haskell updates:

https://discourse.nixos.org/t/call-to-action-for-updating-haskell-packages-after-bump-to-lts-15/6071
