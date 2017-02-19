From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serf: 20150515 -> 0.8.1
Date: Sun, 19 Feb 2017 09:23:04 +0000
Message-ID: <22913.rc101912527@nixpkgs.nixlore.dev>
In-Reply-To: <22913.patch.0360e61d8894@nixpkgs.nixlore.dev>
References: <22913@nixpkgs.nixlore.dev> <22913.patch.0360e61d8894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22913#discussion_r101912527
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/serf/default.nix b/pkgs/servers/serf/default.nix
> @@ -1,17 +1,24 @@
> -{ stdenv, lib, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:

Please use `stdenv.lib`
