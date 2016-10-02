From: "rszibele" <rszibele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepadqq: init at 0.53.0
Date: Sun, 02 Oct 2016 14:04:34 +0000
Message-ID: <19161.rc81470616@nixpkgs.nixlore.dev>
In-Reply-To: <19161.rc81469533@nixpkgs.nixlore.dev>
References: <19161@nixpkgs.nixlore.dev> <19161.rc81469533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19161#discussion_r81470616
X-GitHub-Login: rszibele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/notepadqq/default.nix b/pkgs/applications/editors/notepadqq/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, which, qtbase }:
> +
> +let
> +  version = "v0.53.0";
> +  sources = {

Oh that's cool, didn't know about `fetchSubmodules`.
