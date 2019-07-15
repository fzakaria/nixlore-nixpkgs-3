From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magnetico: init package and service
Date: Mon, 15 Jul 2019 14:47:14 +0000
Message-ID: <64738.rc303475245@nixpkgs.nixlore.dev>
In-Reply-To: <64738.rc303457176@nixpkgs.nixlore.dev>
References: <64738@nixpkgs.nixlore.dev> <64738.rc303457176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64738#discussion_r303475245
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/magnetico/default.nix b/pkgs/applications/networking/p2p/magnetico/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, fetchFromGitHub, buildGoModule, go-bindata }:
> +
> +buildGoModule rec {
> +  name = "magnetico-${version}";

Thank you. We should update the [manual](https://nixos.org/nixpkgs/manual/#sec-language-go), then.
