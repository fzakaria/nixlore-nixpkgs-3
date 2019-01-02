From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init openra-mods
Date: Wed, 02 Jan 2019 01:43:39 +0000
Message-ID: <53163.rc244654272@nixpkgs.nixlore.dev>
In-Reply-To: <53163.rc244653317@nixpkgs.nixlore.dev>
References: <53163@nixpkgs.nixlore.dev> <53163.rc244653317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53163#discussion_r244654272
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra-mods/default.nix b/pkgs/games/openra-mods/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +  dontStrip = true;
> +
> +  meta = {
> +    description = mod.description;
> +    homepage = mod.homepage;
> +    maintainers = with maintainers; [ msteen ];
> +    license = licenses.gpl3;

Yes mate, 

ca: https://github.com/Inq8/CAmod/blob/master/COPYING.
d2: https://github.com/drogoganor/DarkReign/blob/master/COPYING.
gen: https://github.com/MustaphaTR/Generals-Alpha/blob/master/COPYING.
kknd: https://github.com/IceReaper/KKnD/blob/master/COPYING.
ra2: https://github.com/OpenRA/ra2/blob/master/LICENSE.
raclassic: https://github.com/OpenRA/raclassic/blob/master/COPYING.
rv: https://github.com/MustaphaTR/Romanovs-Vengeance/blob/master/LICENSE. 
sp: https://github.com/ABrandau/OpenRAModSDK/blob/master/COPYING.
ura: https://github.com/RAunplugged/uRA/blob/master/COPYING.
yr: https://github.com/cookgreen/yr/blob/master/LICENSE.
