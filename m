From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libpsm2: init at 11.2.156
Date: Mon, 27 Apr 2020 15:10:25 +0000
Message-ID: <85920.rc415896950@nixpkgs.nixlore.dev>
In-Reply-To: <85920@nixpkgs.nixlore.dev>
References: <85920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85920#discussion_r415896950
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/opa-psm2/default.nix b/pkgs/os-specific/linux/opa-psm2/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchFromGitHub, numactl, pkgconfig }:
> +
> +stdenv.mkDerivation rec {
> +  name = "opa-psm2-${version}";
> +  version = "10_10_1_0_36";

Other distributions call this package "libpsm2" (https://repology.org/project/libpsm2/information). 
Also the newest version according to github is 11.2.91 (note also dots instead of underscores).
