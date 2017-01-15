From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add servant sphinx docs to build
Date: Sun, 15 Jan 2017 20:10:42 +0000
Message-ID: <21900.rc96146545@nixpkgs.nixlore.dev>
In-Reply-To: <21900.rc96146380@nixpkgs.nixlore.dev>
References: <21900@nixpkgs.nixlore.dev> <21900.rc96146380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21900#discussion_r96146545
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1,4 +1,4 @@
> -{ pkgs }:
> +{ stdenv, pkgs }:

On the other hand it’s more explicit that way, right?
