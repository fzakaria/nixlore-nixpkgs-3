From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prooftree: cleaning
Date: Wed, 10 Oct 2018 21:41:49 +0000
Message-ID: <48168.rc224251762@nixpkgs.nixlore.dev>
In-Reply-To: <48168.patch.6113d95235e6@nixpkgs.nixlore.dev>
References: <48168@nixpkgs.nixlore.dev> <48168.patch.6113d95235e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48168#discussion_r224251762
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21277,10 +21277,7 @@ with pkgs;
>  
>    libpoly = callPackage ../applications/science/logic/poly {};
>  
> -  prooftree = (with ocaml-ng.ocamlPackages_4_01_0;

Was there maybe a reason this specific version of ocaml was used?
