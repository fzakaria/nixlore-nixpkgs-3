From: "magenbluten" <magenbluten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 5.11.3 -> 6.1.2
Date: Tue, 09 Apr 2019 18:34:21 +0000
Message-ID: <58834.rc273643520@nixpkgs.nixlore.dev>
In-Reply-To: <58834.rc272615790@nixpkgs.nixlore.dev>
References: <58834@nixpkgs.nixlore.dev> <58834.rc272615790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58834#discussion_r273643520
X-GitHub-Login: magenbluten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -50,6 +50,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
>      free = false;
>    };
>  
> +  apache20 = spdx {

sorry. missed that.
