From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Mon, 14 Oct 2019 09:22:59 +0000
Message-ID: <71105.rc334391591@nixpkgs.nixlore.dev>
In-Reply-To: <71105.rc334380140@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.rc334380140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r334391591
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
> @@ -0,0 +1,137 @@
> [...]
> +              autostart = mkOption {
> +                type = types.bool;
> +                default = true;
> +                example = false;
> +                description = "Whether the PPP session is automatically started at boot time.";
> +              };
> +
> +              config = mkOption {

I'm not sure, was more just something to think about
