From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmpi: 3.1.3 -> 4.0.0
Date: Tue, 19 Feb 2019 23:12:31 +0000
Message-ID: <54877.rc258271303@nixpkgs.nixlore.dev>
In-Reply-To: <54877.rc258210820@nixpkgs.nixlore.dev>
References: <54877@nixpkgs.nixlore.dev> <54877.rc258210820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54877#discussion_r258271303
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/scalapack/default.nix b/pkgs/development/libraries/science/math/scalapack/default.nix
> @@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
>      sha256 = "0p1r61ss1fq0bs8ynnx7xq4wwsdvs32ljvwjnx6yxr8gd6pawx0c";
>    };
>  
> +  patches = [ ./openmpi4.patch ];

scalapack is not very actively developed. I will see if can get submit this patch upstream. The patch is self written.
