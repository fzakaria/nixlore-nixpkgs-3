From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2-cutter: 1.8.0 -> 1.8.3
Date: Thu, 11 Jul 2019 13:44:54 +0000
Message-ID: <64626.rc302550536@nixpkgs.nixlore.dev>
In-Reply-To: <64626.patch.3c999af6f6ac@nixpkgs.nixlore.dev>
References: <64626@nixpkgs.nixlore.dev> <64626.patch.3c999af6f6ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64626#discussion_r302550536
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/radare2/cutter.nix b/pkgs/development/tools/analysis/radare2/cutter.nix
> @@ -8,7 +8,7 @@
>  , python3 }:
>  
>  let
> -  version = "1.8.0";
> +  version = "1.8.3";
>  in
>  stdenv.mkDerivation rec {
>    name = "radare2-cutter-${version}";

pname :+1:  :p
