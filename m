From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crystal: 0.26.1 and introduce 0.25.1
Date: Sat, 22 Sep 2018 13:37:07 +0000
Message-ID: <47166.rc219671910@nixpkgs.nixlore.dev>
In-Reply-To: <47166.patch.b7efce77d0fc@nixpkgs.nixlore.dev>
References: <47166@nixpkgs.nixlore.dev> <47166.patch.b7efce77d0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47166#discussion_r219671910
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/shards/default.nix b/pkgs/development/tools/build-managers/shards/default.nix
> @@ -1,28 +1,33 @@
> -{ stdenv, fetchurl, crystal, libyaml, which }:
> +{ stdenv, fetchFromGitHub, crystal, libyaml, which }:

pcre missing here
