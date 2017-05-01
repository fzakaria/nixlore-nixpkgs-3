From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcml: init -> 0.9.5
Date: Mon, 01 May 2017 19:38:07 +0000
Message-ID: <25395.rc114184865@nixpkgs.nixlore.dev>
In-Reply-To: <25395.patch.9379fd54f78c@nixpkgs.nixlore.dev>
References: <25395@nixpkgs.nixlore.dev> <25395.patch.9379fd54f78c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25395#discussion_r114184865
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/srcml/default.nix b/pkgs/applications/version-management/srcml/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  version = "0.9.5";
> +  name = "srcml-${version}";
> +
> +  src = fetchurl {
> +    url = "http://www.sdml.cs.kent.edu/lmcrs/srcML-src.tar.gz";

I still would like to see either an versioned upstream url or a different source.
