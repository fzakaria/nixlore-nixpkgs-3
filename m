From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] futo-restic-proxy, futo-restic: init; nixos/immich: Option to include FUTO Restic backups packages
Date: Sun, 20 Dec 2026 02:09:11 +0000
Message-ID: <604904.rc4990955465@nixpkgs.nixlore.dev>
In-Reply-To: <604904.patch.9b0e3f2e1419@nixpkgs.nixlore.dev>
References: <604904@nixpkgs.nixlore.dev> <604904.patch.9b0e3f2e1419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604904#discussion_r4990955465
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220020911.sM9uFFrgdIkWfI1_m3G361FO8jtmE4zH6QUmDuPHlSI@z>

> diff --git a/pkgs/by-name/re/restic/futo-restic.nix b/pkgs/by-name/re/restic/futo-restic.nix
> @@ -0,0 +1,16 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  restic,
> +  ...
> +}:
> +restic.overrideAttrs (_: {

https://github.com/NixOS/nixpkgs/pull/421201
