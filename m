From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: init at 4.2.0.6
Date: Tue, 19 May 2020 18:55:18 +0000
Message-ID: <86219.rc427528489@nixpkgs.nixlore.dev>
In-Reply-To: <86219.rc427510262@nixpkgs.nixlore.dev>
References: <86219@nixpkgs.nixlore.dev> <86219.rc427510262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86219#discussion_r427528489
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/asf/default.nix b/pkgs/applications/misc/asf/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --run "[ -d logs ] || cp --no-preserve=mode -r $dist/logs ." \
> +      --run "[ -d plugins ] || cp --no-preserve=mode -r $dist/plugins ." \
> +      --run "[ -d www ] || cp --no-preserve=mode -r $dist/www ." \
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Application with primary purpose of idling Steam cards from multiple accounts simultaneously";
> +    homepage = https://github.com/JustArchiNET/ArchiSteamFarm;

Ah sorry, "RFC45, remove all unquoted URLs"
