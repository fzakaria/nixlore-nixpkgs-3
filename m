From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/k3s: add initial k3s service
Date: Fri, 17 Apr 2020 07:06:18 +0000
Message-ID: <84783.rc410031260@nixpkgs.nixlore.dev>
In-Reply-To: <84783.patch.47c75b6e326b@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev> <84783.patch.47c75b6e326b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783#discussion_r410031260
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    enable = mkEnableOption "k3s";
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.k3s;
> +      defaultText = "pkgs.k3s";
> +      example = literalExample "pkgs.k3s";
> +      description = ''

Missing description
