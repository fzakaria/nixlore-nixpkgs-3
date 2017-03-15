From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve lib/trivial and lib/lists docs
Date: Wed, 15 Mar 2017 21:51:35 +0000
Message-ID: <23929.rc106291977@nixpkgs.nixlore.dev>
In-Reply-To: <23929.patch.cb9ff8bfa73f@nixpkgs.nixlore.dev>
References: <23929@nixpkgs.nixlore.dev> <23929.patch.cb9ff8bfa73f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23929#discussion_r106291977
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

I remember @edolstra insisting on that notation for quoting. It's not supposed to be markdown I think (applies also to the other changes in this commit).
