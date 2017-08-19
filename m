From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtools: rdmd -> dtools
Date: Sat, 19 Aug 2017 18:09:48 +0000
Message-ID: <28407.rc134097511@nixpkgs.nixlore.dev>
In-Reply-To: <28407.patch.58ed023bc63a@nixpkgs.nixlore.dev>
References: <28407@nixpkgs.nixlore.dev> <28407.patch.58ed023bc63a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28407#discussion_r134097511
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4037,8 +4039,6 @@ with pkgs;
>  
>    rdfind = callPackage ../tools/filesystems/rdfind { };
>  
> -  rdmd = callPackage ../development/compilers/rdmd { };

Can you add an alias for that as well rdmd -> dtools in `./pkgs/top-level/aliases.nix`?
