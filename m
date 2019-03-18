From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-syslog: init at 1.5
Date: Mon, 18 Mar 2019 05:02:22 +0000
Message-ID: <57738.rc266295422@nixpkgs.nixlore.dev>
In-Reply-To: <57738.patch.a2cfe3a07ca4@nixpkgs.nixlore.dev>
References: <57738@nixpkgs.nixlore.dev> <57738.patch.a2cfe3a07ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57738#discussion_r266295422
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/syslog/default.nix b/pkgs/development/ocaml-modules/syslog/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, ocaml, findlib }:
> +

Please add an assertion making explicit that OCaml ≥ 4.03 is needed.
