From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/types: add signed/unsigned integer types
Date: Thu, 02 Nov 2017 01:20:38 +0000
Message-ID: <27965.rc148424530@nixpkgs.nixlore.dev>
In-Reply-To: <27965.patch.467f6cb4705e@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev> <27965.patch.467f6cb4705e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965#discussion_r148424530
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -107,22 +107,80 @@ rec {
> [...]
>        check = isString;
>        merge = mergeOneOption;
>      };
> 
> -    # Merge multiple definitions by concatenating them (with the given
> -    # separator between the values).
> +    /* Merge multiple definitions by concatenating them (with the given
> +       separator between the values). */

nit: Avoid /* */ comments for small descriptions.
