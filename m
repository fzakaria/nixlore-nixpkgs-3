From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scopes: init
Date: Fri, 17 May 2019 23:27:42 +0000
Message-ID: <61209.rc285314813@nixpkgs.nixlore.dev>
In-Reply-To: <61209.rc283020692@nixpkgs.nixlore.dev>
References: <61209@nixpkgs.nixlore.dev> <61209.rc283020692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61209#discussion_r285314813
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scopes/default.nix b/pkgs/development/compilers/scopes/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +, genie
> +, spirv-tools
> +, spirv-cross
> +, libc-hdrs
> +, clang-hdrs
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "scopes";

Done.
