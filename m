From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve lib/trivial and lib/lists docs
Date: Sat, 18 Mar 2017 23:18:19 +0000
Message-ID: <23929.rc106793754@nixpkgs.nixlore.dev>
In-Reply-To: <23929.rc106291977@nixpkgs.nixlore.dev>
References: <23929@nixpkgs.nixlore.dev> <23929.rc106291977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23929#discussion_r106793754
X-GitHub-Login: zimbatm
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

related: https://github.com/NixOS/nix/pull/1140 who got reverted later
