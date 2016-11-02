From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Wed, 02 Nov 2016 04:57:23 +0000
Message-ID: <16540.rc86073416@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc84534249@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc84534249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r86073416
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/xcode.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/xcode.nix
> @@ -0,0 +1,21 @@
> +{stdenv, fetchurl, xcbuild}:
> +
> +stdenv.mkDerivation {

Either way, very exciting to see the direction it's going 😄 thanks for doing this!
