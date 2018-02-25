From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] janeStreet: 0.9.0 -> 0.10.0 [WIP]
Date: Sun, 25 Feb 2018 10:14:34 +0000
Message-ID: <35439.rc170448204@nixpkgs.nixlore.dev>
In-Reply-To: <35439.patch.84adbd0d9849@nixpkgs.nixlore.dev>
References: <35439@nixpkgs.nixlore.dev> <35439.patch.84adbd0d9849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35439#discussion_r170448204
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/default.nix b/pkgs/development/ocaml-modules/janestreet/default.nix
> @@ -505,111 +510,119 @@ rec {
> [...]
> +    hash = "08w1dx30frj2bxxk8djl23cd43sassjkrmissyhagn9fmq2l904m";
>      propagatedBuildInputs = [ core_kernel ];
>      meta.description = "Topological sort algorithm";
>    };
>  
>    typerep_extended = janePackage {
>      name = "typerep_extended";
> +    version = "0.9.0";

Does it make sense to keep this package?
