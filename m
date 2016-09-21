From: "tavyc" <tavyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvme-cli: init at 0.9
Date: Wed, 21 Sep 2016 18:46:59 +0000
Message-ID: <18814.rc79904752@nixpkgs.nixlore.dev>
In-Reply-To: <18814.rc79874247@nixpkgs.nixlore.dev>
References: <18814@nixpkgs.nixlore.dev> <18814.rc79874247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18814#discussion_r79904752
X-GitHub-Login: tavyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvme-cli/default.nix b/pkgs/os-specific/linux/nvme-cli/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "nvme-cli-${version}";
> +  version = "0.9";
> +
> +  src = fetchurl {

Changed as suggested and rebased, thanks.
