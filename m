From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] nixos/jellyfin: add declarative plugin management
Date: Fri, 01 Jan 2027 04:35:31 +0000
Message-ID: <610036.rc5114678174@nixpkgs.nixlore.dev>
In-Reply-To: <610036.patch.d474ee4c11c9@nixpkgs.nixlore.dev>
References: <610036@nixpkgs.nixlore.dev> <610036.patch.d474ee4c11c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610036#discussion_r5114678174
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101043531.k_TV6pjHtc78Lj1UstrOL4NxzoXIs2NCdE2YbI1YpZ8@z>

> diff --git a/pkgs/by-name/je/jellyfin/plugins/anidb/package.nix b/pkgs/by-name/je/jellyfin/plugins/anidb/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-OeSaRqY8d+ChUHknpQXhvFmEb7z9NcrekrYJ9FERS8w=";
> +  };
> +
> +  projectFile = "Jellyfin.Plugin.AniDB/Jellyfin.Plugin.AniDB.csproj";
> +  nugetDeps = ./deps.json;
> +
> +  meta = {

`meta.maintainers` and `meta.changelog` missing
