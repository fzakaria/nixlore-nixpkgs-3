From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swappy: Init at 1.2.1
Date: Sat, 11 Jul 2020 22:37:15 +0000
Message-ID: <81116.rc453242022@nixpkgs.nixlore.dev>
In-Reply-To: <81116.patch.a04e96d9387a@nixpkgs.nixlore.dev>
References: <81116@nixpkgs.nixlore.dev> <81116.patch.a04e96d9387a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81116#discussion_r453242022
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2235,6 +2235,8 @@ in
>  
>    bash-supergenpass = callPackage ../tools/security/bash-supergenpass { };
>  
> +  swappy = callPackage ../applications/misc/swappy { gtk = gtk3; };

flameshot, a similar tool is in pkgs/tools/misc/flameshot. Not sure if it's important.
