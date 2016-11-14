From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: init 2.2
Date: Mon, 14 Nov 2016 20:31:47 +0000
Message-ID: <20408.rc87886253@nixpkgs.nixlore.dev>
In-Reply-To: <20408.patch.04121437bea4@nixpkgs.nixlore.dev>
References: <20408@nixpkgs.nixlore.dev> <20408.patch.04121437bea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20408#discussion_r87886253
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +, fetchFromGitHub
> +, autoreconfHook }:
> +
> +stdenv.mkDerivation rec {
> +  name = "singularity-${version}";
> +  version = "2.2";
> +
> +  src = fetchFromGitHub {

fetchurl with https://github.com/singularityware/singularity/archive/2.2.tar.gz ?
