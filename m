From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 11 Jun 2019 17:11:12 +0000
Message-ID: <61312.rc292567278@nixpkgs.nixlore.dev>
In-Reply-To: <61312.rc291508206@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.rc291508206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r292567278
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
> @@ -0,0 +1,125 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, gnutar
> +, jdk  # optional (needed for `dsmj` GUI application)
> +, procps
> +, zlib
> +, makeWrapper

Please see my general comment.
