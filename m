From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rename iso_graphical to iso_plasma5
Date: Mon, 27 Jan 2020 21:14:56 +0000
Message-ID: <66640.rc371485927@nixpkgs.nixlore.dev>
In-Reply-To: <66640.rc371484874@nixpkgs.nixlore.dev>
References: <66640@nixpkgs.nixlore.dev> <66640.rc371484874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66640#discussion_r371485927
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -149,9 +149,9 @@ in rec {
>      inherit system;
>    });
>  
> -  iso_graphical = forMatchingSystems [ "x86_64-linux" ] (system: makeIso {
> -    module = ./modules/installer/cd-dvd/installation-cd-graphical-kde.nix;
> -    type = "graphical";
> +  iso_graphical_plasma5 = forMatchingSystems [ "x86_64-linux" ] (system: makeIso {

Yeah that is better :+1:
