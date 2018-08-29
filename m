From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.termonad: Add dontCheck and remove from dont-distribute-packages.
Date: Wed, 29 Aug 2018 18:13:18 +0000
Message-ID: <45690.rc213782090@nixpkgs.nixlore.dev>
In-Reply-To: <45690@nixpkgs.nixlore.dev>
References: <45690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45690#discussion_r213782090
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -27168,15 +27168,15 @@ self: {
>       }) {};

You need to remove the changes to this file.
