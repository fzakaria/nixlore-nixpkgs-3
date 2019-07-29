From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpd: nixos module support for standard users
Date: Mon, 29 Jul 2019 13:05:21 +0000
Message-ID: <62771.rc308217813@nixpkgs.nixlore.dev>
In-Reply-To: <62771.rc308165458@nixpkgs.nixlore.dev>
References: <62771@nixpkgs.nixlore.dev> <62771.rc308165458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62771#discussion_r308217813
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -54,6 +54,14 @@ in {
>          '';
>        };
>  
> +      startSystemWide = mkOption {

> the appropriateness of specifying normal users for NixOS modules

That's not really what this is. This is about making it available in a declarative way to normal users but not forcing it to run.

> should all agree

I'm not sure that all those that should agree are seeing this... ;-)
