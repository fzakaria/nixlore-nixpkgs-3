From: "renatoGarcia" <renatoGarcia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.icecream: init at 2.0.0
Date: Sun, 26 Apr 2020 03:45:46 +0000
Message-ID: <86029.rc415205471@nixpkgs.nixlore.dev>
In-Reply-To: <86029.rc415188608@nixpkgs.nixlore.dev>
References: <86029@nixpkgs.nixlore.dev> <86029.rc415188608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86029#discussion_r415205471
X-GitHub-Login: renatoGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7312,6 +7312,10 @@ in {
>  
>    rxv     = callPackage ../development/python-modules/rxv     { };
>  
> +  executing = callPackage ../development/python-modules/executing { };
> +
> +  icecream = callPackage ../development/python-modules/icecream { };

Ok, I have sorted them the best I could. Earlier when coding the first unsorted version, my first thought was put the packages ordered by name, but the list is not really sorted. Some places have a semblance of order, only to be followed by some unsorted names, and then some ordered names again... Then, as the instructions at the file beginning say nothing about sorting, I just put the names at the end. :-)

I think that to avoid this kind of confusion, if the intent is have a sorted list, that should be written on file top instructions and the out of place names be reordered. Should I open an issue to discuss about that further?
