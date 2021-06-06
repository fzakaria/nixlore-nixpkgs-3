From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sun, 06 Jun 2021 00:07:41 +0000
Message-ID: <59999.rc646051368@nixpkgs.nixlore.dev>
In-Reply-To: <59999.patch.a1ed62e586a5@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.patch.a1ed62e586a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r646051368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18713,10 +18719,6 @@ in
>  
>    jflex = callPackage ../development/libraries/java/jflex { };
>  
> -  junit = callPackage ../development/libraries/java/junit { antBuild = releaseTools.antBuild; };
> -
> -  junixsocket = callPackage ../development/libraries/java/junixsocket { };

Those need alias entries.
