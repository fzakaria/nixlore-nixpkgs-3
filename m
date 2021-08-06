From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 06 Aug 2021 07:26:42 +0000
Message-ID: <66415.rc684010346@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r684010346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/deliantra/deliantra-arch.nix b/pkgs/games/deliantra/deliantra-arch.nix
> @@ -0,0 +1,27 @@
> [...]
> +    export DELIANTRA_DATADIR="$out"
> +    ${deliantra-server}/bin/cfutil --install-arch .
> +  '';
> +
> +  meta = with lib; {
> +    description = "Archetype data for the Deliantra free MMORPG";
> +    homepage = "http://www.deliantra.net/";
> +    license = licenses.gpl2;

Do you know if the license is gpl2Only or gpl2Plus?
