From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openldap: 2.4.44 -> 2.4.45 ; minikube: 0.19.1 -> 0.20.0
Date: Thu, 22 Jun 2017 15:22:03 +0000
Message-ID: <26766.rc123541260@nixpkgs.nixlore.dev>
In-Reply-To: <26766.rc123540449@nixpkgs.nixlore.dev>
References: <26766@nixpkgs.nixlore.dev> <26766.rc123540449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26766#discussion_r123541260
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/minikube/default.nix b/pkgs/applications/networking/cluster/minikube/default.nix
> @@ -14,23 +14,23 @@ let
>    # instead, we download localkube ourselves and shove it into the minikube binary. The versions URL that minikube uses is
>    # currently https://storage.googleapis.com/minikube/k8s_releases.json
>  
> -  localkube-version = "1.6.0";
> +  localkube-version = "1.6.3";

`https://storage.googleapis.com/minikube/k8sReleases/v${localkube-version}/localkube-linux-amd64` does not exist for 1.6.4
