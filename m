From: "akavel" <akavel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zmq: init at 20180726
Date: Fri, 19 Oct 2018 20:57:24 +0000
Message-ID: <48585.rc226779915@nixpkgs.nixlore.dev>
In-Reply-To: <48585.rc226701635@nixpkgs.nixlore.dev>
References: <48585@nixpkgs.nixlore.dev> <48585.rc226701635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48585#discussion_r226779915
X-GitHub-Login: akavel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/zmq/lwt.nix b/pkgs/development/ocaml-modules/zmq/lwt.nix
> @@ -0,0 +1,10 @@
> +{ stdenv, ocaml, findlib, dune, zmq, lwt3, stdint }:

Oh, sorry, didn't know how this works; just picked what looked like the newest (at the time I was writing this); now that you ask, I noticed there's a separate `ocaml_lwt` attribute, and lwt4 was apparently added in the meantime indeed. Thanks.
