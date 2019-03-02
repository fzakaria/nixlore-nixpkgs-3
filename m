From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ping: init 0.6.0
Date: Sat, 02 Mar 2019 09:17:32 +0000
Message-ID: <56428.rc261820341@nixpkgs.nixlore.dev>
In-Reply-To: <56428.rc261717391@nixpkgs.nixlore.dev>
References: <56428@nixpkgs.nixlore.dev> <56428.rc261717391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56428#discussion_r261820341
X-GitHub-Login: xiorcale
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

I did clean the history, but I'm not sure I did it correctly (I'm not used to squash commits...). Can you confirm that everything is good ?
