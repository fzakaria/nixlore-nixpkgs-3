From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppx_deriving_yojson: 3.5.1 -> 3.5.2
Date: Tue, 10 Mar 2020 15:26:58 +0000
Message-ID: <82085.rc390400229@nixpkgs.nixlore.dev>
In-Reply-To: <82085.rc390269699@nixpkgs.nixlore.dev>
References: <82085@nixpkgs.nixlore.dev> <82085.rc390269699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82085#discussion_r390400229
X-GitHub-Login: anmonteiro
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

Indeed -- not sure if my mistake or if it changed under me for some reason. Anyways, fixed now.
