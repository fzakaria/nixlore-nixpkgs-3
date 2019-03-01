From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ping: init 0.6.0
Date: Fri, 01 Mar 2019 18:51:35 +0000
Message-ID: <56428.rc261717391@nixpkgs.nixlore.dev>
In-Reply-To: <56428.patch.527d23657826@nixpkgs.nixlore.dev>
References: <56428@nixpkgs.nixlore.dev> <56428.patch.527d23657826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56428#discussion_r261717391
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22746,7 +22748,7 @@ in
>  
>    phabricator = callPackage ../misc/phabricator { };
>  
> -  physlock = callPackage ../misc/screensavers/physlock { };
> +  physlock = callPackage ../misc/screensavers/physlock { };

Trailing whitespace here as well.
