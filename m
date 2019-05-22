From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: remove unnecessary patch, unbreak
Date: Wed, 22 May 2019 20:55:48 +0000
Message-ID: <61593.rc286683519@nixpkgs.nixlore.dev>
In-Reply-To: <61593.rc285190613@nixpkgs.nixlore.dev>
References: <61593@nixpkgs.nixlore.dev> <61593.rc285190613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61593#discussion_r286683519
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -5085,27 +5084,6 @@ broken-packages:
>    - hakismet
>    - hakka
>    - hako
> -  - hakyll

Do broken packages get automatically added to this file? If so, then unmarking revdeps, having them fail and get re-added doesn't seem so bad.
