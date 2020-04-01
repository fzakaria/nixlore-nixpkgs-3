From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: 3.1.2 -> 3.1.2 and 2.16.5 split to helm 2 and 3
Date: Wed, 01 Apr 2020 17:26:26 +0000
Message-ID: <83219.rc401785270@nixpkgs.nixlore.dev>
In-Reply-To: <83219.rc398125076@nixpkgs.nixlore.dev>
References: <83219@nixpkgs.nixlore.dev> <83219.rc398125076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83219#discussion_r401785270
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm2/default.nix b/pkgs/applications/networking/cluster/helm2/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, buildGoModule, fetchFromGitHub, installShellFiles, Security }:
> +
> +buildGoModule rec {
> +  pname = "helm";
> +  version = "2.16.3";

It's actually one more released already :) https://github.com/helm/helm/releases/tag/v2.16.5 IMO could be updated later as a separate change.
