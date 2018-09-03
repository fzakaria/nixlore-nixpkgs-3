From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Mon, 03 Sep 2018 13:38:12 +0000
Message-ID: <45670.rc214692360@nixpkgs.nixlore.dev>
In-Reply-To: <45670.rc214550602@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev> <45670.rc214550602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#discussion_r214692360
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
> @@ -0,0 +1,427 @@
> [...]
> +    extraOpts = mkOption {
> +      description = "Kubernetes apiserver extra command line options.";
> +      default = "";
> +      type = str;
> +    };
> +
> +    extraSANs = mkOption {
> +      description = "Extra x509 Subject Alternative Names to be added to the kubernetes apiserver tls cert.";

Great, thanks!
