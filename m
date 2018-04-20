From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnushogi: init at 1.4.2
Date: Fri, 20 Apr 2018 19:03:13 +0000
Message-ID: <39275.rc183142820@nixpkgs.nixlore.dev>
In-Reply-To: <39275.rc183141243@nixpkgs.nixlore.dev>
References: <39275@nixpkgs.nixlore.dev> <39275.rc183141243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39275#discussion_r183142820
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnushogi/default.nix b/pkgs/games/gnushogi/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "gnushogi-${version}";
> +  version = "1.4.2";
> +  buildInputs = [ zlib ];
> +
> +  src = fetchurl {
> +    url = "https://ftp.gnu.org/gnu/gnushogi/${name}.tar.gz";

Oh, right, changed! :)
