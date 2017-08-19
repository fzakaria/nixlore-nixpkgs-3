From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtools: rdmd -> dtools
Date: Sat, 19 Aug 2017 21:13:14 +0000
Message-ID: <28407.rc134100938@nixpkgs.nixlore.dev>
In-Reply-To: <28407.rc134097511@nixpkgs.nixlore.dev>
References: <28407@nixpkgs.nixlore.dev> <28407.rc134097511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28407#discussion_r134100938
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4037,8 +4039,6 @@ with pkgs;
>  
>    rdfind = callPackage ../tools/filesystems/rdfind { };
>  
> -  rdmd = callPackage ../development/compilers/rdmd { };

Done, thanks.
