From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 5.11.3 -> 6.1.2
Date: Fri, 05 Apr 2019 14:34:57 +0000
Message-ID: <58834.rc272615790@nixpkgs.nixlore.dev>
In-Reply-To: <58834.r223310552@nixpkgs.nixlore.dev>
References: <58834@nixpkgs.nixlore.dev> <58834.r223310552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58834#discussion_r272615790
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -50,6 +50,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
>      free = false;
>    };
>  
> +  apache20 = spdx {

This license is already in the file as `asl20`.
