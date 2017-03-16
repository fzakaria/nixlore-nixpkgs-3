From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve lib/trivial and lib/lists docs
Date: Thu, 16 Mar 2017 13:44:16 +0000
Message-ID: <23929.rc106419539@nixpkgs.nixlore.dev>
In-Reply-To: <23929.rc106291977@nixpkgs.nixlore.dev>
References: <23929@nixpkgs.nixlore.dev> <23929.rc106291977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23929#discussion_r106419539
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -6,8 +6,8 @@ rec {
>  
>    inherit (builtins) head tail length isList elemAt concatLists filter elem genList;
>  
> -  /*  Create a list consisting of a single element.  `singleton x' is
> -      sometimes more convenient with respect to indentation than `[x]'
> +  /*  Create a list consisting of a single element.  `singleton x` is

I don’t see any pro in that notation, but maybe it has an advantage I overlooked. Syntax is the least important aspect of nearly anything, that’s probably why there’s so much bikeshedding. :)
