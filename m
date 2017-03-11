From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krfb: expose kde 5 version
Date: Sat, 11 Mar 2017 17:08:13 +0000
Message-ID: <23755.rc105537644@nixpkgs.nixlore.dev>
In-Reply-To: <23755.patch.2a9208cd2421@nixpkgs.nixlore.dev>
References: <23755@nixpkgs.nixlore.dev> <23755.patch.2a9208cd2421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23755#discussion_r105537644
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/krfb.nix b/pkgs/applications/kde/krfb.nix
> @@ -0,0 +1,21 @@
> [...]
> +}:
> +
> +let
> +  unwrapped =
> +    kdeApp {
> +      name = "krfb";
> +      meta = {
> +        license = with lib.licenses; [ gpl2 fdl12 ];

Please add yourself to `meta.maintainers`!
