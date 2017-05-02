From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Tue, 02 May 2017 09:23:33 +0000
Message-ID: <25426.rc114279133@nixpkgs.nixlore.dev>
In-Reply-To: <25426.rc114279106@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev> <25426.rc114279106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#discussion_r114279133
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes-addons/dashboard.nix b/nixos/modules/services/cluster/kubernetes-addons/dashboard.nix
> @@ -0,0 +1,85 @@
> [...]
> +                            "requests" = {
> +                                "cpu" = "100m";
> +                                "memory" = "50Mi";
> +                            };
> +                        };
> +                    }];
> +                    "tolerations" = [{
> +                        "key" = "CriticalAddonsOnly";

I mean taint
