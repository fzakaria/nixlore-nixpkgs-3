From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meilisearch: init
Date: Wed, 08 Apr 2020 12:17:48 +0000
Message-ID: <84578.rc405479710@nixpkgs.nixlore.dev>
In-Reply-To: <84578.r389917902@nixpkgs.nixlore.dev>
References: <84578@nixpkgs.nixlore.dev> <84578.r389917902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84578#discussion_r405479710
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -346,6 +346,7 @@ in
>        zoneminder = 314;
>        paperless = 315;
>        #mailman = 316;  # removed 2019-08-30
> +      meilisearch = 317;

https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md
