From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envconsul: init at 0.6.2
Date: Sun, 19 Feb 2017 03:43:42 +0000
Message-ID: <22915.rc101908096@nixpkgs.nixlore.dev>
In-Reply-To: <22915.patch.1973a2953681@nixpkgs.nixlore.dev>
References: <22915@nixpkgs.nixlore.dev> <22915.patch.1973a2953681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22915#discussion_r101908096
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/envconsul/default.nix b/pkgs/tools/system/envconsul/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:

`lib` is typically accessed via `stdenv.lib`.
