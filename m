From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: init at 1.4.2
Date: Tue, 11 Feb 2020 17:01:14 +0000
Message-ID: <79846.rc377769367@nixpkgs.nixlore.dev>
In-Reply-To: <79846.r356830725@nixpkgs.nixlore.dev>
References: <79846@nixpkgs.nixlore.dev> <79846.r356830725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79846#discussion_r377769367
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd-cli/default.nix b/pkgs/applications/networking/cluster/argocd-cli/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, buildGoPackage, fetchFromGitHub, packr }:
> +
> +buildGoPackage rec {
> +  pname = "argocd-cli";
> +  version = "1.3.0";

Latest version is https://github.com/argoproj/argo-cd/releases/tag/v1.4.2
