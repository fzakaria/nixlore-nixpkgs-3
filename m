From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio-{,headless}-experimental: 17.79 -> 18.26
Date: Tue, 07 Apr 2020 09:54:37 +0000
Message-ID: <84523.rc404684013@nixpkgs.nixlore.dev>
In-Reply-To: <84523.rc404454894@nixpkgs.nixlore.dev>
References: <84523@nixpkgs.nixlore.dev> <84523.rc404454894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84523#discussion_r404684013
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
> @@ -186,6 +186,9 @@ let
>          libXrandr
>          libXi
>          libGL
> +        xlibs.libSM
> +        xlibs.libICE
> +        xlibs.libXext

Yeah, that works. Thanks also for the hint regarding aliases, didn't know that!
