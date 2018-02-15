From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcpc: init at version 20070122
Date: Thu, 15 Feb 2018 15:21:52 +0000
Message-ID: <34965.rc168507620@nixpkgs.nixlore.dev>
In-Reply-To: <34965.patch.2b7e912c5789@nixpkgs.nixlore.dev>
References: <34965@nixpkgs.nixlore.dev> <34965.patch.2b7e912c5789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34965#discussion_r168507620
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/libdsk/default.nix b/pkgs/misc/emulators/libdsk/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchurl }:
> +
> +with stdenv.lib;

Probably move this to meta, since you're not using any of stdenv.lib elsewhere and it may cause confusion
