From: "rixed" <rixed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-syslog: init at 1.5
Date: Sat, 16 Mar 2019 17:41:04 +0000
Message-ID: <57738.rc266209259@nixpkgs.nixlore.dev>
In-Reply-To: <57738.rc266186255@nixpkgs.nixlore.dev>
References: <57738@nixpkgs.nixlore.dev> <57738.rc266186255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57738#discussion_r266209259
X-GitHub-Login: rixed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -522,6 +522,8 @@ let
>  
>      ocaml_sqlite3 = callPackage ../development/ocaml-modules/sqlite3 { };
>  
> +    ocaml_syslog = callPackage ../development/ocaml-modules/syslog { };

Changed. TBH beside the symbolic name of the packages I have no idea what this ocamlPackages attribute set is used for.
