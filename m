From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kubernetes: 1.9.7 -> 1.10.3
Date: Fri, 25 May 2018 09:45:58 +0000
Message-ID: <41073.rc190844097@nixpkgs.nixlore.dev>
In-Reply-To: <41073.rc190839091@nixpkgs.nixlore.dev>
References: <41073@nixpkgs.nixlore.dev> <41073.rc190839091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41073#discussion_r190844097
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
> @@ -16,16 +16,16 @@ with lib;
> [...]
>      repo = "kubernetes";
>      rev = "v${version}";
> -    sha256 = "1dykh48c6bvypg51mlxjdyrggpjq597mjj83xgj1pfadsy6pp9bh";
> +    sha256 = "1la9cdf5a67kg72xn4bn5mib1caiv5vxsjmnxqsmx0m7vhbv5i4n";
>    };
>  
> -  # go > 1.10 should be fixed by https://github.com/kubernetes/kubernetes/pull/60373
> +  # go > 1.10 should be fixed by https://github.com/kubernetes/kubernetes/pull/60597

According to https://github.com/kubernetes/community/blob/master/contributors/devel/development.md, minimum Golang version required for 1.10 is v1.9.1. And the official version states in External Dependencies for kubernetes 1.10 is v1.9.3: https://github.com/kubernetes/kubernetes/blob/master/CHANGELOG-1.10.md
