From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs / nodejs: Add back older 6.x node version for GHCJS
Date: Tue, 08 Aug 2017 18:17:18 +0000
Message-ID: <28017.rc131991640@nixpkgs.nixlore.dev>
In-Reply-To: <28017.rc131894608@nixpkgs.nixlore.dev>
References: <28017@nixpkgs.nixlore.dev> <28017.rc131894608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28017#discussion_r131991640
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2628,6 +2628,10 @@ with pkgs;
>      libtool = darwin.cctools;
>    };
>  
> +  nodejs-ghcjs = callPackage ../development/web/nodejs/v6-ghcjs.nix {

Done
