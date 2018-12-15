From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/munin: New options (and some bugfixes) for service configuration
Date: Sat, 15 Dec 2018 02:17:00 +0000
Message-ID: <51980.rc241934333@nixpkgs.nixlore.dev>
In-Reply-To: <51980.rc241914388@nixpkgs.nixlore.dev>
References: <51980@nixpkgs.nixlore.dev> <51980.rc241914388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51980#discussion_r241934333
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/munin.nix b/nixos/modules/services/monitoring/munin.nix
> @@ -24,6 +24,10 @@ let
>        logdir    /var/log/munin
>        rundir    /run/munin
>  
> +      ${if cronCfg.extraCSS != ""

Done.
