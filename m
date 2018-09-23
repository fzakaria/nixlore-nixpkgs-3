From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crystal: 0.26.1 and introduce 0.25.1
Date: Sun, 23 Sep 2018 11:28:20 +0000
Message-ID: <47166.rc219695742@nixpkgs.nixlore.dev>
In-Reply-To: <47166.rc219671910@nixpkgs.nixlore.dev>
References: <47166@nixpkgs.nixlore.dev> <47166.rc219671910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47166#discussion_r219695742
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/shards/default.nix b/pkgs/development/tools/build-managers/shards/default.nix
> @@ -1,28 +1,33 @@
> -{ stdenv, fetchurl, crystal, libyaml, which }:
> +{ stdenv, fetchFromGitHub, crystal, libyaml, which }:

Thanks!
