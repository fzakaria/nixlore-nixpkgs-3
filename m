From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add fake hashes
Date: Thu, 10 Jan 2019 17:26:27 +0000
Message-ID: <53754.rc246850961@nixpkgs.nixlore.dev>
In-Reply-To: <53754.r191324575@nixpkgs.nixlore.dev>
References: <53754@nixpkgs.nixlore.dev> <53754.r191324575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53754#discussion_r246850961
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -294,4 +294,5 @@ rec {
>    */
>    isFunction = f: builtins.isFunction f ||
>      (f ? __functor && isFunction (f.__functor f));
> +

Probably should not touch this file if it's going in misc
