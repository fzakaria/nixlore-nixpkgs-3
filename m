From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add fake hashes
Date: Thu, 10 Jan 2019 13:32:12 +0000
Message-ID: <53754.rc246758254@nixpkgs.nixlore.dev>
In-Reply-To: <53754@nixpkgs.nixlore.dev>
References: <53754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53754#discussion_r246758254
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -294,4 +294,11 @@ rec {
>    */
>    isFunction = f: builtins.isFunction f ||
>      (f ? __functor && isFunction (f.__functor f));
> +
> +  # Etalon fake hashes. Can be used as hash placeholders, when computing hash

What is "Etalon"?
