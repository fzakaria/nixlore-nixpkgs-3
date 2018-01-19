From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: doc: implement related packages in the manual (again)
Date: Fri, 19 Jan 2018 14:04:29 +0000
Message-ID: <33898.rc162629220@nixpkgs.nixlore.dev>
In-Reply-To: <33898.patch.ee3220440da5@nixpkgs.nixlore.dev>
References: <33898@nixpkgs.nixlore.dev> <33898.patch.ee3220440da5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33898#discussion_r162629220
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -81,6 +81,31 @@ rec {
> [...]
> +  /* Split type into two subtypes by predicate `p`, assume
> +
> +       forall x y . x < y if p x == true && p y == false
> +
> +     compare elements of the same subtype with `yes` and `no`
> +     comparisons respectively.
> +  */
> +  splitByAndCompare = p: yes: no: a: b:

Please provide a usage example for these functions.
