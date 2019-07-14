From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] proj: 5.2.0 -> 6.1.1
Date: Sun, 14 Jul 2019 07:56:46 +0000
Message-ID: <64551.rc303232146@nixpkgs.nixlore.dev>
In-Reply-To: <64551.rc303231990@nixpkgs.nixlore.dev>
References: <64551@nixpkgs.nixlore.dev> <64551.rc303231990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64551#discussion_r303232146
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10553,6 +10553,8 @@ in
>  
>    gdal_1_11 = callPackage ../development/libraries/gdal/gdal-1_11.nix { };

I was flirting with the idea with removing it, but it's "used" by gplates (which is broken right now on master), tried updating the gplates package, but ran into some GL header issues and it didn't seem worth the effort.
