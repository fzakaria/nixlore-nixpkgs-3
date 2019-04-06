From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyre: 0.0.20 -> 0.0.22
Date: Sat, 06 Apr 2019 14:58:33 +0000
Message-ID: <58618.rc272798309@nixpkgs.nixlore.dev>
In-Reply-To: <58618.rc272795269@nixpkgs.nixlore.dev>
References: <58618@nixpkgs.nixlore.dev> <58618.rc272795269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58618#discussion_r272798309
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -55,6 +55,8 @@ let
>  
>      base64 = callPackage ../development/ocaml-modules/base64 { };
>  
> +    base64_3_1_0 = callPackage ../development/ocaml-modules/base64/v3_1_0.nix { };

I shuffled that around (base64_2 and the default is now version 3)
