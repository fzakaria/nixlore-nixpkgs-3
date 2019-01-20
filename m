From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fff: init at 1.5
Date: Sun, 20 Jan 2019 22:23:54 +0000
Message-ID: <54388.rc249298499@nixpkgs.nixlore.dev>
In-Reply-To: <54388.patch.1691f369526e@nixpkgs.nixlore.dev>
References: <54388@nixpkgs.nixlore.dev> <54388.patch.1691f369526e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54388#discussion_r249298499
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fff/default.nix b/pkgs/applications/misc/fff/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, lib, fetchFromGitHub, makeWrapper, bash, xdg_utils, file, coreutils }:
> +
> +with lib;

You seem to only use `lib` for `makeSearchPath`
