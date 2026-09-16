From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quake3-server: add default baseq3
Date: Wed, 16 Sep 2026 21:01:07 +0000
Message-ID: <551446.rc4030739359@nixpkgs.nixlore.dev>
In-Reply-To: <551446.patch.3855b024de5e@nixpkgs.nixlore.dev>
References: <551446@nixpkgs.nixlore.dev> <551446.patch.3855b024de5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551446#discussion_r4030739359
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260916210107.4ybyXK5f69jIySaACHwyLTJksJhpqnfZ3Xhu6gtRJI0@z>

> diff --git a/nixos/modules/services/games/quake3-server.nix b/nixos/modules/services/games/quake3-server.nix
> @@ -21,31 +21,11 @@ let
> [...]
> -    message = ''
> -      Unfortunately, we cannot download ${name} automatically.
> -      Please purchase a legitimate copy of Quake 3 and change into the installation directory.
> -
> -      You can either add all relevant files to the nix-store like this:
> -      mkdir /tmp/baseq3
> -      cp baseq3/pak*.pk3 /tmp/baseq3
> -      nix-store --add-fixed sha256 --recursive /tmp/baseq3

I feel like we should preserve this somewhere
