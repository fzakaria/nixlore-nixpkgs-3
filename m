From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/misc/mosquitto-go-auth: init at 0.2.0
Date: Mon, 16 Dec 2019 16:22:05 +0000
Message-ID: <60376.rc358328737@nixpkgs.nixlore.dev>
In-Reply-To: <60376.patch.1c711ac46dd8@nixpkgs.nixlore.dev>
References: <60376@nixpkgs.nixlore.dev> <60376.patch.1c711ac46dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60376#discussion_r358328737
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/mosquitto-go-auth/default.nix b/pkgs/misc/mosquitto-go-auth/default.nix
> @@ -0,0 +1,47 @@
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub, pkgs }:
> +
> +buildGoPackage rec {

They seem to have `go.mod` and `go.sum` files in their repo, did you try to build it with `buildGoModule`?
