From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prooftree: cleaning
Date: Thu, 11 Oct 2018 00:11:12 +0000
Message-ID: <48168.rc224279833@nixpkgs.nixlore.dev>
In-Reply-To: <48168.rc224251762@nixpkgs.nixlore.dev>
References: <48168@nixpkgs.nixlore.dev> <48168.rc224251762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48168#discussion_r224279833
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21277,10 +21277,7 @@ with pkgs;
>  
>    libpoly = callPackage ../applications/science/logic/poly {};
>  
> -  prooftree = (with ocaml-ng.ocamlPackages_4_01_0;

I suppose it was not compatible with our default, newer ocaml before that.
