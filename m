From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openrazer: init at 2.6.0
Date: Sat, 27 Jul 2019 18:01:05 +0000
Message-ID: <64552.rc307972864@nixpkgs.nixlore.dev>
In-Reply-To: <64552.rc304132446@nixpkgs.nixlore.dev>
References: <64552@nixpkgs.nixlore.dev> <64552.rc304132446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552#discussion_r307972864
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2292,6 +2292,9 @@ in {
>  
>    odfpy = callPackage ../development/python-modules/odfpy { };
>  
> +  openrazer = callPackage ../development/python-modules/openrazer/pylib.nix { };
> +  openrazer-daemon = callPackage ../development/python-modules/openrazer/daemon.nix { };

Not sure if I did this correctly.  Please advise if any further changes need to be made regarding this alias.
