From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad: 4.0.7 -> 5.0.0
Date: Tue, 31 Jul 2018 13:39:46 +0000
Message-ID: <44122.rc206531074@nixpkgs.nixlore.dev>
In-Reply-To: <44122.rc205971239@nixpkgs.nixlore.dev>
References: <44122@nixpkgs.nixlore.dev> <44122.rc205971239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44122#discussion_r206531074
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

It is 55mb large. This is fine.
