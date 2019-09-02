From: "mstarzyk" <mstarzyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miller: 5.4.0 -> 5.5.0
Date: Mon, 02 Sep 2019 22:45:24 +0000
Message-ID: <67963.rc320052629@nixpkgs.nixlore.dev>
In-Reply-To: <67963.rc320051071@nixpkgs.nixlore.dev>
References: <67963@nixpkgs.nixlore.dev> <67963.rc320051071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67963#discussion_r320052629
X-GitHub-Login: mstarzyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/miller/default.nix b/pkgs/tools/text/miller/default.nix
> @@ -1,15 +1,13 @@
> -{ stdenv, fetchFromGitHub, autoreconfHook, flex, libtool }:
> +{ stdenv, fetchurl, autoreconfHook, flex, libtool }:

You are right. Fixed. Thanks for spotting this.
