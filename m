From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Declare several versions of OCamlformat
Date: Mon, 25 May 2020 16:44:18 +0000
Message-ID: <88799.rc430015305@nixpkgs.nixlore.dev>
In-Reply-To: <88799.patch.bd1212313a2f@nixpkgs.nixlore.dev>
References: <88799@nixpkgs.nixlore.dev> <88799.patch.bd1212313a2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88799#discussion_r430015305
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9078,7 +9078,13 @@ in
>  
>    ocaml-crunch = ocamlPackages.crunch.bin;
>  
> -  ocamlformat = callPackage ../development/tools/ocaml/ocamlformat { };
> +  ocamlformat_0_11_0 = callPackage ../development/tools/ocaml/ocamlformat/0.11.0.nix { };

Do we really need all these versions though and when do get old versions removed again?
