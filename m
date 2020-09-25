From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelogin: init at 0.0.6
Date: Fri, 25 Sep 2020 07:16:28 +0000
Message-ID: <83519.rc494793798@nixpkgs.nixlore.dev>
In-Reply-To: <83519.patch.b3a9dad7c46b@nixpkgs.nixlore.dev>
References: <83519@nixpkgs.nixlore.dev> <83519.patch.b3a9dad7c46b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83519#discussion_r494793798
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubelogin/default.nix b/pkgs/applications/networking/cluster/kubelogin/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, buildGoModule, go, ... }:

Why ... ?
