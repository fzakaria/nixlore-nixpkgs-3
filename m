From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevent: Make OpenSSL dependency optional
Date: Mon, 18 Sep 2017 16:24:08 +0000
Message-ID: <29522.rc139471449@nixpkgs.nixlore.dev>
In-Reply-To: <29522.rc139437439@nixpkgs.nixlore.dev>
References: <29522@nixpkgs.nixlore.dev> <29522.rc139437439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29522#discussion_r139471449
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libevent/default.nix b/pkgs/development/libraries/libevent/default.nix
> @@ -1,4 +1,9 @@
> -{ stdenv, fetchurl, openssl, findutils }:
> +{
> +  stdenv, fetchurl, findutils,

I've seen the comma go both at the beginning and the end and I also find it a bit unbalanced to have a bunch of items on the first line with the open bracket but none on the last line with the close bracket. That being said, it's a minor quibble so I've changed to your recommendation here.
