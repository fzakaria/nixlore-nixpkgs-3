From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Tue, 27 Sep 2016 23:50:38 +0000
Message-ID: <19023.rc80820052@nixpkgs.nixlore.dev>
In-Reply-To: <19023.patch.5bc7ae7adb66@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev> <19023.patch.5bc7ae7adb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#discussion_r80820052
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
> @@ -1,55 +1,67 @@
> [...]
> +}:
> +
> +with lib;
>  
>  stdenv.mkDerivation rec {
>    name = "kubernetes-${version}";
> -  version = "1.2.4";
> +  version = "1.3.5";

@offlinehacker I don't know if you noticed but the latest release is now `v1.4.0` (https://github.com/kubernetes/kubernetes/releases/tag/v1.4.0).
