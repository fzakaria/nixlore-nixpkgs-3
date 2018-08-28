From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 1.9.0 -> 1.11.0
Date: Tue, 28 Aug 2018 15:59:01 +0000
Message-ID: <45709.rc213374225@nixpkgs.nixlore.dev>
In-Reply-To: <45709@nixpkgs.nixlore.dev>
References: <45709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45709#discussion_r213374225
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/3.6.nix b/pkgs/development/libraries/protobuf/3.6.nix
> @@ -0,0 +1,6 @@
> +{ callPackage, lib, ... }:
> +
> +lib.overrideDerivation (callPackage ./generic-v3.nix {

you should use overrideAttrs instead according to https://nixos.org/nixpkgs/manual/#sec-pkg-overrideDerivation
