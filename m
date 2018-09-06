From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elk: 6.2.4 -> 6.3.2
Date: Thu, 06 Sep 2018 04:29:11 +0000
Message-ID: <44038.rc215491928@nixpkgs.nixlore.dev>
In-Reply-To: <44038.rc215441253@nixpkgs.nixlore.dev>
References: <44038@nixpkgs.nixlore.dev> <44038.rc215441253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44038#discussion_r215491928
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/kibana/6.x.nix b/pkgs/development/tools/misc/kibana/6.x.nix
> @@ -1,17 +1,45 @@
> -{ stdenv, makeWrapper, fetchurl, elk6Version, nodejs, coreutils, which }:
> +{ elk6Version
> +, enableUnfree ? true

Also see: https://github.com/NixOS/nixpkgs/commit/3f889f30bee92c3f2d5eaf53e56aef68f61efc4a
