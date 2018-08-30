From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.termonad: Add dontCheck and remove from dont-distribute-packages.
Date: Thu, 30 Aug 2018 00:37:56 +0000
Message-ID: <45690.rc213875017@nixpkgs.nixlore.dev>
In-Reply-To: <45690.rc213782090@nixpkgs.nixlore.dev>
References: <45690@nixpkgs.nixlore.dev> <45690.rc213782090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45690#discussion_r213875017
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -27168,15 +27168,15 @@ self: {
>       }) {};

Hi @mpickering thanks for the review.

When I originally sent this PR, I think I might have based it on the wrong commit, which is why it appeared that I had made changes to `pkgs/development/haskell-modules/hackage-packages.nix`.

I have fixed it in commit e0e2b3f.
