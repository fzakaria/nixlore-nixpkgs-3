From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pfsshell: init at 1.1.0
Date: Mon, 03 Feb 2020 10:34:57 +0000
Message-ID: <79142.rc374028521@nixpkgs.nixlore.dev>
In-Reply-To: <79142.rc374024969@nixpkgs.nixlore.dev>
References: <79142@nixpkgs.nixlore.dev> <79142.rc374024969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79142#discussion_r374028521
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/pfsshell/default.nix b/pkgs/tools/filesystems/pfsshell/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, meson, ninja }:
> +
> +stdenv.mkDerivation rec {
> +  version = "unstable-2020-01-10";

Mainly because they' ve changed the buildsystem to meson and i wouldn't rewrite the derivation twice.
