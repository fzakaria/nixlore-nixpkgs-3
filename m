From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocaml-protoc: init at 1.2.0
Date: Tue, 17 Sep 2019 15:56:38 +0000
Message-ID: <68962.rc325251420@nixpkgs.nixlore.dev>
In-Reply-To: <68962.patch.19bd5c75759e@nixpkgs.nixlore.dev>
References: <68962@nixpkgs.nixlore.dev> <68962.patch.19bd5c75759e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68962#discussion_r325251420
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -715,6 +715,8 @@ let
>  
>      process = callPackage ../development/ocaml-modules/process { };
>  
> +    protoc = callPackage ../development/ocaml-modules/protoc { };

The attribute and the directory names should be `ocaml-protoc`.
