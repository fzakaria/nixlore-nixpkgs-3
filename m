From: "rongcuid" <rongcuid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmix: init at 16.12.1
Date: Wed, 01 Feb 2017 01:47:59 +0000
Message-ID: <22324.rc98814938@nixpkgs.nixlore.dev>
In-Reply-To: <22324.rc98814352@nixpkgs.nixlore.dev>
References: <22324@nixpkgs.nixlore.dev> <22324.rc98814352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22324#discussion_r98814938
X-GitHub-Login: rongcuid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/kde-5/applications/kmix.nix b/pkgs/desktops/kde-5/applications/kmix.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +let
> +  unwrapped =
> +    kdeApp {
> +      name = "kmix";
> +      meta = {
> +        license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
> +        #maintainers = [ lib.maintainers.ttuegel ];

I am trying to add myself as maintainer... The instruction in `default.nix` of kde-5/applications doesn't make sense at all.
