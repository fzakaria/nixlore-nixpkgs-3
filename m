From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: remove unnecessary patch, unbreak
Date: Fri, 17 May 2019 16:05:29 +0000
Message-ID: <61593.rc285190613@nixpkgs.nixlore.dev>
In-Reply-To: <61593.patch.82eea1933b4f@nixpkgs.nixlore.dev>
References: <61593@nixpkgs.nixlore.dev> <61593.patch.82eea1933b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61593#discussion_r285190613
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -5085,27 +5084,6 @@ broken-packages:
>    - hakismet
>    - hakka
>    - hako
> -  - hakyll

Please don't unmark all those broken packages unless you are certain (i.e. you have personally verified) that they actually compile. I'm pretty sure that not all of those packages will build even if `hakyll` itself is fixed.
