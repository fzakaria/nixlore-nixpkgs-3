From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-syslog: init at 1.5
Date: Sat, 16 Mar 2019 15:50:06 +0000
Message-ID: <57738.rc266205649@nixpkgs.nixlore.dev>
In-Reply-To: <57738.rc266186255@nixpkgs.nixlore.dev>
References: <57738@nixpkgs.nixlore.dev> <57738.rc266186255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57738#discussion_r266205649
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -522,6 +522,8 @@ let
>  
>      ocaml_sqlite3 = callPackage ../development/ocaml-modules/sqlite3 { };
>  
> +    ocaml_syslog = callPackage ../development/ocaml-modules/syslog { };

I think that  `syslog` is enough.
