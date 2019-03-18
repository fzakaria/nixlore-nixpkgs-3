From: "rixed" <rixed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-syslog: init at 1.5
Date: Mon, 18 Mar 2019 10:31:28 +0000
Message-ID: <57738.rc266376938@nixpkgs.nixlore.dev>
In-Reply-To: <57738.rc266205710@nixpkgs.nixlore.dev>
References: <57738@nixpkgs.nixlore.dev> <57738.rc266205710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57738#discussion_r266376938
X-GitHub-Login: rixed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/syslog/default.nix b/pkgs/development/ocaml-modules/syslog/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, ocaml, findlib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ocaml-syslog";

I see
