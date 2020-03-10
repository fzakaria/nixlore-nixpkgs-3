From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppx_deriving_yojson: 3.5.1 -> 3.5.2
Date: Tue, 10 Mar 2020 12:10:44 +0000
Message-ID: <82085.rc390269699@nixpkgs.nixlore.dev>
In-Reply-To: <82085.patch.bc98f4e149e4@nixpkgs.nixlore.dev>
References: <82085@nixpkgs.nixlore.dev> <82085.patch.bc98f4e149e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82085#discussion_r390269699
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving_yojson/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_yojson/default.nix
> @@ -4,15 +4,15 @@
> [...]
>  
>    minimumOCamlVersion = "4.04";
>  
>    src = fetchFromGitHub {
>      owner = "ocaml-ppx";
>      repo = "ppx_deriving_yojson";
>      rev = "v${version}";
> -    sha256 = "13nscby635vab9jf5pl1wgmdmqw192nf2r26m3gr01hp3bpn38zh";

This hash seems wrong:

> hash mismatch in fixed-output derivation '/nix/store/rcws8q6q6k84gs0vxsvwkk2x6xpkiy5c-source':
  wanted: sha256:098rpjbykp7ffhs62mgxlk7349l665xh1w1m8ldj6rjb690cc945
  got:    sha256:1vbhmnhnj1aa4jrp8xqi52nggwj7vrml83z2j0r0qzvl65v02mc0
