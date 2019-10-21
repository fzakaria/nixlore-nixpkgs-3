From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: elm-format GHC 8.8.1 patch
Date: Mon, 21 Oct 2019 20:58:23 +0000
Message-ID: <71583.rc337236379@nixpkgs.nixlore.dev>
In-Reply-To: <71583.patch.148d4a214a1a@nixpkgs.nixlore.dev>
References: <71583@nixpkgs.nixlore.dev> <71583.patch.148d4a214a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71583#discussion_r337236379
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -6322,7 +6322,6 @@ broken-packages:
>    - incremental-computing
>    - incremental-maps
>    - increments
> -  - indents

unmark `indets` as broken as this package seems to be working correctly now. Unfortunetely we still can't use it with elm-format.

This can be excluded from the PR.
