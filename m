From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 2.79b -> 2.80
Date: Tue, 30 Jul 2019 17:45:17 +0000
Message-ID: <65606.rc308854344@nixpkgs.nixlore.dev>
In-Reply-To: <65606.patch.67209e1b20ea@nixpkgs.nixlore.dev>
References: <65606@nixpkgs.nixlore.dev> <65606.patch.67209e1b20ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65606#discussion_r308854344
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -75,12 +77,6 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  postInstall = optionalString enableNumpy

Not really sure if `-DPYTHON_NUMPY_PATH` replaces this.
