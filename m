From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helm: 2.11 -> 2.14.1
Date: Wed, 17 Jul 2019 23:25:26 +0000
Message-ID: <64979.rc304681867@nixpkgs.nixlore.dev>
In-Reply-To: <64979.patch.37d001311d3d@nixpkgs.nixlore.dev>
References: <64979@nixpkgs.nixlore.dev> <64979.patch.37d001311d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64979#discussion_r304681867
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, buildGoPackage, fetchFromGitHub }:
>  
>  buildGoPackage rec {
> -  version = "2.11.0";
> +  version = "2.14.1";

I think we should do [2.14.2](https://github.com/helm/helm/releases/tag/v2.14.2)
