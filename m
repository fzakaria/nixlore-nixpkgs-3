From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added support for Factorio's experimental branch.
Date: Sun, 21 Jan 2018 20:02:46 +0000
Message-ID: <33957.rc162823550@nixpkgs.nixlore.dev>
In-Reply-To: <33957.rc161908192@nixpkgs.nixlore.dev>
References: <33957@nixpkgs.nixlore.dev> <33957.rc161908192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33957#discussion_r162823550
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
> @@ -14,19 +15,38 @@ let
>  
>    # NB If you nix-prefetch-url any of these, be sure to add a --name arg,
>    #    where the ultimate "_" (before the version) is changed to a "-".
> +  experimentalOrFinal = if experimental then "experimental" else "final";

@jtojnar Is there any remaining issues?
