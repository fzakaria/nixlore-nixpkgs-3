From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Wed, 24 May 2017 14:53:25 +0000
Message-ID: <25426.rc118275186@nixpkgs.nixlore.dev>
In-Reply-To: <25426.rc114278427@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev> <25426.rc114278427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#discussion_r118275186
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes.nix b/nixos/modules/services/cluster/kubernetes.nix
> @@ -175,6 +201,14 @@ in {
>          type = types.nullOr types.str;
>        };
>  
> +      storageBackend = mkOption {
> +        description = ''
> +          Kubernetes apiserver storage backend.
> +        '';
> +        default = "etcd2";

yes
