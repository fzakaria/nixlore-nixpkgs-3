From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avian: add meta.maintainers
Date: Sun, 22 Oct 2017 23:40:15 +0000
Message-ID: <30697.rc146148688@nixpkgs.nixlore.dev>
In-Reply-To: <30697.patch.7562ed51f6ff@nixpkgs.nixlore.dev>
References: <30697@nixpkgs.nixlore.dev> <30697.patch.7562ed51f6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30697#discussion_r146148688
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/avian/default.nix b/pkgs/development/compilers/avian/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, zlib, jdk }:
> +{ stdenv, fetchFromGitHub, zlib, jdk, lib }:

`lib` is also available as `stdenv.lib`
