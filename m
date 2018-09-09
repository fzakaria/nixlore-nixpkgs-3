From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbuilder: 1.0.1 -> dune: 1.1.1
Date: Sun, 09 Sep 2018 10:27:24 +0000
Message-ID: <46411.rc216153687@nixpkgs.nixlore.dev>
In-Reply-To: <46411.patch.0f6a35723bac@nixpkgs.nixlore.dev>
References: <46411@nixpkgs.nixlore.dev> <46411.patch.0f6a35723bac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46411#discussion_r216153687
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1398,8 +1400,6 @@ with pkgs;
>  
>    interlock = callPackage ../servers/interlock {};
>  
> -  jbuilder = callPackage ../development/tools/ocaml/jbuilder { };

Please also add it to `pkgs/top-level/aliases.nix`
