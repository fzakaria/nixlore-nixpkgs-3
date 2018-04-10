From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.js_of_ocaml-lwt: init at 3.1.0
Date: Tue, 10 Apr 2018 08:34:20 +0000
Message-ID: <38637.rc180336378@nixpkgs.nixlore.dev>
In-Reply-To: <38637.rc180331584@nixpkgs.nixlore.dev>
References: <38637@nixpkgs.nixlore.dev> <38637.rc180331584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38637#discussion_r180336378
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -326,6 +326,8 @@ let
>  
>      js_of_ocaml-compiler = callPackage ../development/tools/ocaml/js_of_ocaml/compiler.nix {};
>  
> +    js_of_ocaml-lwt = callPackage ../development/tools/ocaml/js_of_ocaml/lwt.nix {};

How many would be such a “point”? I have one more such jsoo library to add.
