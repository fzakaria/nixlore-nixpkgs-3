From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg binary to outputs and use nodejs dependency
Date: Sat, 17 Feb 2018 09:57:57 +0000
Message-ID: <35063.rc168917860@nixpkgs.nixlore.dev>
In-Reply-To: <35063.patch.b214b7ef5ec7@nixpkgs.nixlore.dev>
References: <35063@nixpkgs.nixlore.dev> <35063.patch.b214b7ef5ec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35063#discussion_r168917860
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn/default.nix b/pkgs/development/tools/yarn/default.nix
> @@ -1,26 +0,0 @@
> -{ stdenv, nodejs, fetchzip, makeWrapper }:
> -
> -stdenv.mkDerivation rec {

I think, this package was intentionally added by @offlinehacker
