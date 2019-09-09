From: "vyorkin" <vyorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.rpclib: init at 5.9.0
Date: Mon, 09 Sep 2019 08:51:44 +0000
Message-ID: <68305.rc322128898@nixpkgs.nixlore.dev>
In-Reply-To: <68305.rc322019815@nixpkgs.nixlore.dev>
References: <68305@nixpkgs.nixlore.dev> <68305.rc322019815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68305#discussion_r322128898
X-GitHub-Login: vyorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/rpclib/default.nix b/pkgs/development/ocaml-modules/rpclib/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "rpclib";
> +  version = "5.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mirage";
> +    repo = "ocaml-rpc";
> +    rev = "v${version}";
> +    sha256 = "108cw68kqzqbdbspdbdw8xrj186hrp0qz9kzslbsn0ls945641sy";

thanks, it is wrong, it should be `1swnnmmnkn53mxqpckdnd1j8bz0wksqznjbv0zamspxyqybmancq` instead, just checked with the `nix-prefetch-github mirage ocaml-rpc --rev 2525190d7c95c4ad19f90e0d90796a59fa320847`
