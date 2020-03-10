From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: Revive the haproxy user and group
Date: Tue, 10 Mar 2020 21:04:21 +0000
Message-ID: <80904.rc390610741@nixpkgs.nixlore.dev>
In-Reply-To: <80904.rc390462744@nixpkgs.nixlore.dev>
References: <80904@nixpkgs.nixlore.dev> <80904.rc390462744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80904#discussion_r390610741
X-GitHub-Login: infinisil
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

AH yeah indeed, see also https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md
