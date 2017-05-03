From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Wed, 03 May 2017 13:12:29 +0000
Message-ID: <25426.rc114539813@nixpkgs.nixlore.dev>
In-Reply-To: <25426.rc114451623@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev> <25426.rc114451623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#discussion_r114539813
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -712,16 +712,23 @@ in {
>      };
>  
>      dns = {
> -      enable = mkEnableOption "Kubernetes dns addon.";
> +      enable = mkEnableOption "kubernetes dns service.";

ok, will do
