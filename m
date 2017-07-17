From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bump rivet, yoda, lhapdf
Date: Mon, 17 Jul 2017 19:14:13 +0000
Message-ID: <27366.rc127798344@nixpkgs.nixlore.dev>
In-Reply-To: <27366.patch.ae8eff8b7b3a@nixpkgs.nixlore.dev>
References: <27366@nixpkgs.nixlore.dev> <27366.patch.ae8eff8b7b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27366#discussion_r127798344
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/lhapdf/default.nix b/pkgs/development/libraries/physics/lhapdf/default.nix
> @@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "http://www.hepforge.org/archive/lhapdf/LHAPDF-${version}.tar.gz";
> -    sha256 = "005jfapdj3mmk62p9qgvw7nyg93pqy249p1xy2ws1qx42xj76lih";
> +    sha256 = "0gfjps7v93n0rrdndkhp22d93y892bf76pnzdhqbish0cigkkxph";

Do you have an idea how this can happen? Does the authors reupload their archives or is the archive regenerated? In the latter case `fetchzip` would be the better choice.
