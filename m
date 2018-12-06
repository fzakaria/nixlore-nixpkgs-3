From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-filetransfer: init at unstable-2018-10-22
Date: Thu, 06 Dec 2018 04:45:55 +0000
Message-ID: <51576.rc239327059@nixpkgs.nixlore.dev>
In-Reply-To: <51576.patch.670036d3a72b@nixpkgs.nixlore.dev>
References: <51576@nixpkgs.nixlore.dev> <51576.patch.670036d3a72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51576#discussion_r239327059
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/qr-filetransfer/default.nix b/pkgs/tools/networking/qr-filetransfer/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "qr-filetransfer-unstable-${version}";
> +  version = "2018-10-22";
> +  rev = "b1e5b91aa2aa469f870c62074e879d46e353edae";

Can you move this into `fetchFromGitHub`?
