From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alembic: use threadsafe hdf5
Date: Tue, 16 Jan 2018 09:23:02 +0000
Message-ID: <30682.rc161698120@nixpkgs.nixlore.dev>
In-Reply-To: <30682.rc161651768@nixpkgs.nixlore.dev>
References: <30682@nixpkgs.nixlore.dev> <30682.rc161651768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30682#discussion_r161698120
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/alembic/default.nix b/pkgs/development/libraries/alembic/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec
>  
>    outputs = [ "bin" "dev" "out" "lib" ];
>  
> -  buildInputs = [ unzip cmake openexr hdf5 ];
> +  buildInputs = [ unzip cmake openexr hdf5-threadsafe ];

Done.
