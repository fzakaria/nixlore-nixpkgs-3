From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ping: init 0.6.0
Date: Thu, 28 Feb 2019 18:10:20 +0000
Message-ID: <56428.rc261318284@nixpkgs.nixlore.dev>
In-Reply-To: <56428.rc260582277@nixpkgs.nixlore.dev>
References: <56428@nixpkgs.nixlore.dev> <56428.rc260582277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56428#discussion_r261318284
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9016,6 +9016,8 @@ in
>  
>    phantomjs2 = libsForQt5.callPackage ../development/tools/phantomjs2 { };
>  
> +  ping = callPackages ../development/web/ping { };

I'd say `applications/networking` would be the best place currently.

We usually clean up the actual organization eventually.
