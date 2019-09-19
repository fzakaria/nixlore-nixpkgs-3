From: "vyorkin" <vyorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocaml-protoc: init at 1.2.0
Date: Thu, 19 Sep 2019 18:31:53 +0000
Message-ID: <68962.rc326322772@nixpkgs.nixlore.dev>
In-Reply-To: <68962.rc326180896@nixpkgs.nixlore.dev>
References: <68962@nixpkgs.nixlore.dev> <68962.rc326180896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68962#discussion_r326322772
X-GitHub-Login: vyorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -715,6 +715,8 @@ let
>  
>      process = callPackage ../development/ocaml-modules/process { };
>  
> +    ocaml-protoc = callPackage ../development/ocaml-modules/ocaml-protoc { };

oh, I've forgotten to update after changing the `protoc`->`ocaml-protoc`
