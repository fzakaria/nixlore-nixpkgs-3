From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad: 4.0.7 -> 5.0.0
Date: Sun, 29 Jul 2018 12:09:18 +0000
Message-ID: <44122.rc205971239@nixpkgs.nixlore.dev>
In-Reply-To: <44122.patch.71b579f9d49e@nixpkgs.nixlore.dev>
References: <44122@nixpkgs.nixlore.dev> <44122.patch.71b579f9d49e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44122#discussion_r205971239
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -1,72 +1,56 @@
> [...]
>  
>    meta = {
>      description = "Free Software EDA Suite";
>      homepage = http://www.kicad-pcb.org/;
> -    license = stdenv.lib.licenses.gpl2;
> -    maintainers = with stdenv.lib.maintainers; [viric];
> -    platforms = with stdenv.lib.platforms; linux;
> -    hydraPlatforms = []; # 'output limit exceeded' error on hydra

Was the package size reduced?
