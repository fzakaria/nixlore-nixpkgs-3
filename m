From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamPlay Compatibility Tools: Proton-GE, Boxtron, Roberta, Luxtorpeda
Date: Wed, 22 Feb 2023 20:02:44 +0000
Message-ID: <73323.c1440723492@nixpkgs.nixlore.dev>
In-Reply-To: <73323@nixpkgs.nixlore.dev>
References: <73323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73323#issuecomment-1440723492
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 i am still using this a [custom module](https://github.com/Shawn8901/nix-configuration/blob/main/modules/nixos/steam-compat-tools.nix) on my system, which is basically an implementation like https://github.com/NixOS/nixpkgs/pull/189398 but without any modifications on the steam module (i dont want to override it), which is working without any issues for me. As addition i have a package that provides me a proton-ge that can be found [here](https://github.com/Shawn8901/nix-configuration/blob/main/packages/proton-ge-custom/default.nix).
The combination of both is working quite solid. The only thing that does sometimes annoy me, steam does not like it, if `STEAM_EXTRA_COMPAT_TOOLS_PATHS` changes, then i have to reselect the proton runtime inside steam.
