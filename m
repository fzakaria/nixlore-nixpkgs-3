From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibtex2html: init at 1.98
Date: Mon, 17 Oct 2016 15:07:25 +0000
Message-ID: <19627.rc83664130@nixpkgs.nixlore.dev>
In-Reply-To: <19627@nixpkgs.nixlore.dev>
References: <19627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19627#discussion_r83664130
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -45,6 +45,8 @@ let
>  
>      base64 = callPackage ../development/ocaml-modules/base64 { };
>  
> +    bibtex2html = callPackage ../tools/misc/bibtex2html { };
> +
>      bolt = callPackage ../development/ocaml-modules/bolt { };

This package does not build an OCaml library: it does not belong to `ocaml-packages.nix`.
