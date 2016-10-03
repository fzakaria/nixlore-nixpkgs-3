From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [WIP] Add: dunst service
Date: Mon, 03 Oct 2016 04:28:38 +0000
Message-ID: <11167.rc81489986@nixpkgs.nixlore.dev>
In-Reply-To: <11167.patch.a913884e280d@nixpkgs.nixlore.dev>
References: <11167@nixpkgs.nixlore.dev> <11167.patch.a913884e280d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11167#discussion_r81489986
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -270,6 +270,7 @@
>        toxvpn = 247;
>        squeezelite = 248;
>        turnserver = 249;
> +      dunst = 250;

Doesn't look like these are ever used in the configuration, am I missing something?
