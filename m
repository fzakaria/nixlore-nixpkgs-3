From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] KDE PIM Applications
Date: Sun, 23 Jul 2017 07:17:29 +0000
Message-ID: <27224.rc128912214@nixpkgs.nixlore.dev>
In-Reply-To: <27224.patch.22b6a93fadb9@nixpkgs.nixlore.dev>
References: <27224@nixpkgs.nixlore.dev> <27224.patch.22b6a93fadb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27224#discussion_r128912214
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/akonadi/default.nix b/pkgs/applications/kde/akonadi/default.nix
> @@ -1,28 +1,24 @@
> [...]
>  mkDerivation {
>    name = "akonadi";
>    meta = {
>      license = [ lib.licenses.lgpl21 ];
> -    maintainers = [ lib.maintainers.ttuegel ];
> +    maintainers = kdepimTeam;
>    };
>    patches = copyPathsToStore (lib.readPathsFromFile ./. ./series);

What is the reason for copying patches to the store?
