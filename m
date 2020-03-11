From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: Revive the haproxy user and group
Date: Wed, 11 Mar 2020 19:40:43 +0000
Message-ID: <80904.rc391216681@nixpkgs.nixlore.dev>
In-Reply-To: <80904.rc390462744@nixpkgs.nixlore.dev>
References: <80904@nixpkgs.nixlore.dev> <80904.rc390462744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80904#discussion_r391216681
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -448,7 +448,7 @@ in
>        #tcpcryptd = 93; # unused
>        firebird = 95;
>        keys = 96;
> -      #haproxy = 97; # DynamicUser as of 2019-11-08
> +      haproxy = 97;

Updated to use dynamically allocated ids instead.
