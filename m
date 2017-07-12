From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 8.17.6 -> 9.4.5
Date: Wed, 12 Jul 2017 21:45:19 +0000
Message-ID: <27159.rc127080629@nixpkgs.nixlore.dev>
In-Reply-To: <27159.rc127073635@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev> <27159.rc127073635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159#discussion_r127080629
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -475,6 +526,7 @@ in {
>          gitAndTools.git
>          openssh
>          nodejs
> +        procps

This has always been necessary. If you go to Admin Area -> Monitoring -> Background Jobs, you get a 500 otherwise.
