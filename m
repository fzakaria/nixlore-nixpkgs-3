From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: Use alternative interpreters in multilib envs
Date: Thu, 06 Dec 2018 02:12:55 +0000
Message-ID: <51588.rc239307542@nixpkgs.nixlore.dev>
In-Reply-To: <51588.r182058726@nixpkgs.nixlore.dev>
References: <51588@nixpkgs.nixlore.dev> <51588.r182058726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51588#discussion_r239307542
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cutelyst/default.nix b/pkgs/development/libraries/cutelyst/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, lib, fetchFromGitHub, cmake, pkgconfig, makeWrapper
> -, qtbase, libuuid, libcap, uwsgi, grantlee }:
> +, qtbase, libuuid, libcap, uwsgi, grantlee, pcre-cpp }:

This change has nothing to do with this pull request/commit, why is it there?
