From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagej: init at 150
Date: Mon, 01 May 2017 16:25:28 +0000
Message-ID: <25249.rc114149553@nixpkgs.nixlore.dev>
In-Reply-To: <25249.patch.5aeab6cce8a7@nixpkgs.nixlore.dev>
References: <25249@nixpkgs.nixlore.dev> <25249.patch.5aeab6cce8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25249#discussion_r114149553
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imagej/default.nix b/pkgs/applications/graphics/imagej/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, lib, fetchurl, jre, unzip, makeWrapper }:

`lib` is also available via `stdenv.lib`.
