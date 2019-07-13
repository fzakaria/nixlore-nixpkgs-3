From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-server: 1.14 -> 1.14.3
Date: Sat, 13 Jul 2019 01:00:34 +0000
Message-ID: <63848.rc303185103@nixpkgs.nixlore.dev>
In-Reply-To: <63848.rc302255930@nixpkgs.nixlore.dev>
References: <63848@nixpkgs.nixlore.dev> <63848.rc302255930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63848#discussion_r303185103
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21661,12 +21661,9 @@ in
> [...]
>  
> -  minecraft-server = minecraft-server_1_14;
> +  minecraft-server = minecraft-server-versions.latest;
>  
> -  inherit (callPackages ../games/minecraft-server { })
> -    minecraft-server_1_14
> -    minecraft-server_1_13_2
> -    minecraft-server_1_12_2;

Okay well I'm okay with doing it in this case, because these versions have only been introduced recently and aren't in the last release.
