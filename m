From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init shiori
Date: Sun, 22 Sep 2019 16:53:31 +0000
Message-ID: <69255.rc326910135@nixpkgs.nixlore.dev>
In-Reply-To: <69255.rc326909458@nixpkgs.nixlore.dev>
References: <69255@nixpkgs.nixlore.dev> <69255.rc326909458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69255#discussion_r326910135
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/shiori/default.nix b/pkgs/servers/web-apps/shiori/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {

Well, the Nixpkgs documentation does say that:

> The function `buildGoPackage` builds legacy Go programs, not supporting Go modules.

This gives the impression that `buildGoModule` is preferred ^^
