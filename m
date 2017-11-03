From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/types: add signed/unsigned integer types
Date: Fri, 03 Nov 2017 11:18:32 +0000
Message-ID: <27965.rc148757544@nixpkgs.nixlore.dev>
In-Reply-To: <27965.rc148424203@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev> <27965.rc148424203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965#discussion_r148757544
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -196,6 +254,15 @@ rec {
>        functor = (defaultFunctor name) // { wrapped = elemType; };
>      };
>  
> +    # TODO: deprecate, like `list'

In the removed doc commit. I hope I don’t forget to remove it when PR-ing that.
