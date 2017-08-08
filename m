From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs / nodejs: Add back older 6.x node version for GHCJS
Date: Tue, 08 Aug 2017 12:13:26 +0000
Message-ID: <28017.rc131894608@nixpkgs.nixlore.dev>
In-Reply-To: <28017.patch.f551ab540207@nixpkgs.nixlore.dev>
References: <28017@nixpkgs.nixlore.dev> <28017.patch.f551ab540207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28017#discussion_r131894608
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2628,6 +2628,10 @@ with pkgs;
>      libtool = darwin.cctools;
>    };
>  
> +  nodejs-ghcjs = callPackage ../development/web/nodejs/v6-ghcjs.nix {

Can you add a comment linking to the relevant issues?
