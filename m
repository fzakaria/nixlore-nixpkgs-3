From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kube3d
Date: Mon, 01 Jul 2019 08:20:51 +0000
Message-ID: <61190.rc298929069@nixpkgs.nixlore.dev>
In-Reply-To: <61190.patch.35efc84284c9@nixpkgs.nixlore.dev>
References: <61190@nixpkgs.nixlore.dev> <61190.patch.35efc84284c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61190#discussion_r298929069
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "kube3d-${version}";

Can be: `pname = "kube3d";`
