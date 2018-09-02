From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Sun, 02 Sep 2018 19:36:37 +0000
Message-ID: <45670.rc214550788@nixpkgs.nixlore.dev>
In-Reply-To: <45670.patch.466beb02143f@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev> <45670.patch.466beb02143f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#discussion_r214550788
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -230,556 +126,22 @@ in {
> [...]
> +      description = "Automatically setup x509 certificates and keys for the entire cluster.";
> +      default = false;
> +      type = types.bool;
> +    };
> +
>      featureGates = mkOption {
> -      description = "List set of feature gates";
> +      description = "List set of feature gates.";

Another "list set"
