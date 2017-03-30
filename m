From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] slimserver: Init at 7.9.0 (pkg + module)
Date: Thu, 30 Mar 2017 18:05:41 +0000
Message-ID: <24008.rc108996572@nixpkgs.nixlore.dev>
In-Reply-To: <24008.rc106779817@nixpkgs.nixlore.dev>
References: <24008@nixpkgs.nixlore.dev> <24008.rc106779817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24008#discussion_r108996572
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -288,6 +288,7 @@
>        kresd = 270;
>        rpc = 271;
>        geoip = 272;
> +      slimserver = 273;

slimserver definitely has non-transient state (settings, music library metadata). So should I use a static UID?
