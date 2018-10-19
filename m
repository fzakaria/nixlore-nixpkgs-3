From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zmq: init at 20180726
Date: Fri, 19 Oct 2018 16:11:05 +0000
Message-ID: <48585.rc226701635@nixpkgs.nixlore.dev>
In-Reply-To: <48585.patch.1855814edf52@nixpkgs.nixlore.dev>
References: <48585@nixpkgs.nixlore.dev> <48585.patch.1855814edf52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48585#discussion_r226701635
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/zmq/lwt.nix b/pkgs/development/ocaml-modules/zmq/lwt.nix
> @@ -0,0 +1,10 @@
> +{ stdenv, ocaml, findlib, dune, zmq, lwt3, stdint }:

Why did you choose lwt-3? Does it work with version 4?
