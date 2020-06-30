From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add proper descriptions to some `settings` option types
Date: Tue, 30 Jun 2020 16:47:02 +0000
Message-ID: <88828.rc447831159@nixpkgs.nixlore.dev>
In-Reply-To: <88828.rc438538270@nixpkgs.nixlore.dev>
References: <88828@nixpkgs.nixlore.dev> <88828.rc438538270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88828#discussion_r447831159
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -583,6 +583,9 @@ rec {
>        functor = (defaultFunctor name) // { wrapped = [ t1 t2 ]; };
>      };
>  
> +    oneOrMore = t: either t (listOf t)

Agreed, it's not really that useful.
