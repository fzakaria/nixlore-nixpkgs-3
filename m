From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: unstable-2019-07-28 -> 0.5.0
Date: Sun, 20 Oct 2019 15:52:45 +0000
Message-ID: <70971.rc336784522@nixpkgs.nixlore.dev>
In-Reply-To: <70971.patch.d50116f49c66@nixpkgs.nixlore.dev>
References: <70971@nixpkgs.nixlore.dev> <70971.patch.d50116f49c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70971#discussion_r336784522
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -1,35 +1,38 @@
> [...]
>  
>      runHook postInstall
>    '';
>  
>    meta = with stdenv.lib; {
>      homepage = "https://github.com/diasurgical/devilutionX";
>      description = "Diablo build for modern operating systems";
> +    longDescription = "To make it work, it is necessary to put diabdat.mpq file in ~/.local/share/diasurgical/devilution";

```suggestion
    longDescription = "In order to play this game a copy of diabdat.mpq is required. Place a copy of diabdat.mpq in ~/.local/share/diasurgical/devilution before executing the game.";
```
