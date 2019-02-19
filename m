From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmpi: 3.1.3 -> 4.0.0
Date: Tue, 19 Feb 2019 20:14:16 +0000
Message-ID: <54877.rc258210820@nixpkgs.nixlore.dev>
In-Reply-To: <54877.patch.dbf51353854f@nixpkgs.nixlore.dev>
References: <54877@nixpkgs.nixlore.dev> <54877.patch.dbf51353854f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54877#discussion_r258210820
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/scalapack/default.nix b/pkgs/development/libraries/science/math/scalapack/default.nix
> @@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
>      sha256 = "0p1r61ss1fq0bs8ynnx7xq4wwsdvs32ljvwjnx6yxr8gd6pawx0c";
>    };
>  
> +  patches = [ ./openmpi4.patch ];

Can you add a comment with a link to this patch being submitted upstream or an explanation for why this patch is specific to nixpkgs?
