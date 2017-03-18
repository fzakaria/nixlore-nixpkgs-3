From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] slimserver: Init at 7.9.0 (pkg + module)
Date: Sat, 18 Mar 2017 12:57:34 +0000
Message-ID: <24008.rc106780249@nixpkgs.nixlore.dev>
In-Reply-To: <24008.rc106779817@nixpkgs.nixlore.dev>
References: <24008@nixpkgs.nixlore.dev> <24008.rc106779817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24008#discussion_r106780249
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

I didn't know about dynamic ids yet. Maybe it would make sense to put a comment in the ids file that dynamic ids are available? Best placed at the end of the list where one would add a new entry?
