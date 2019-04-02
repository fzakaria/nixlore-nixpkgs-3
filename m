From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.rope: 0.6.1 -> 0.6.2
Date: Tue, 02 Apr 2019 03:45:49 +0000
Message-ID: <58729.rc271125057@nixpkgs.nixlore.dev>
In-Reply-To: <58729.patch.dc0929016750@nixpkgs.nixlore.dev>
References: <58729@nixpkgs.nixlore.dev> <58729.patch.dc0929016750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58729#discussion_r271125057
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/rope/default.nix b/pkgs/development/ocaml-modules/rope/default.nix
> @@ -3,9 +3,9 @@
>  let param =
>    if stdenv.lib.versionAtLeast ocaml.version "4.03"
>    then {
> -    version = "0.6.1";
> -    url = " https://github.com/Chris00/ocaml-rope/releases/download/0.6.1/rope-0.6.1.tbz";
> -    sha256 = "1zqh28jz1zjb0l354wi1046qpkwmk582ssz0gsqh6d44wpspdxk2";
> +    version = "0.6.2";
> +    url = " https://github.com/Chris00/ocaml-rope/releases/download/0.6.2/rope-0.6.2.tbz";

Leading space in URL? Also, would it be easier to use `rec` and splice in `$version` ?
