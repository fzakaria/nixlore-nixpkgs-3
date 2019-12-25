From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Wed, 25 Dec 2019 13:50:03 +0000
Message-ID: <75866.rc361314344@nixpkgs.nixlore.dev>
In-Reply-To: <75866.rc361231110@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.rc361231110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r361314344
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spacenav-cube-example/default.nix b/pkgs/applications/misc/spacenav-cube-example/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, libspnav, libX11, mesa_glu}:
> +
> +stdenv.mkDerivation {
> +  pname = "spacenav-cube-example";

I've extracted this into its own derivation after seeing the discussion in https://github.com/NixOS/nixpkgs/pull/12402
I'll be happy to change this, if there is consensus that that will be merged.
