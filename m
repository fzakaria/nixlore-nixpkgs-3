From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Thu, 27 Sep 2018 23:48:22 +0000
Message-ID: <47159.rc221109310@nixpkgs.nixlore.dev>
In-Reply-To: <47159.rc221103518@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.rc221103518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r221109310
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -360,6 +360,7 @@ in rec {
>    tests.netdata = callTest tests/netdata.nix { };
>    tests.networking.networkd = callSubTests tests/networking.nix { networkd = true; };
>    tests.networking.scripted = callSubTests tests/networking.nix { networkd = false; };
> +  tests.nextcloud = callTest tests/nextcloud.nix { };

Maybe.  Either way this path needs to be adjusted :sweat_smile:
