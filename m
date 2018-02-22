From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discover: init at 5.15.3
Date: Thu, 22 Feb 2018 03:12:24 +0000
Message-ID: <34756.rc169845035@nixpkgs.nixlore.dev>
In-Reply-To: <34756.rc167219449@nixpkgs.nixlore.dev>
References: <34756@nixpkgs.nixlore.dev> <34756.rc167219449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34756#discussion_r169845035
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15009,7 +15009,7 @@ with pkgs;
>    inherit (gnome3) evince;
>    evolution_data_server = gnome3.evolution_data_server;
>  
> -  keepass = callPackage ../applications/misc/keepass { 
> +  keepass = callPackage ../applications/misc/keepass {

emacs trims it automatically but I could split it out of course.
