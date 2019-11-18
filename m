From: "choas" <choas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] sapmachine: init at 13.0.1
Date: Mon, 18 Nov 2019 22:16:05 +0000
Message-ID: <72385.rc347638277@nixpkgs.nixlore.dev>
In-Reply-To: <72385.rc347634280@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev> <72385.rc347634280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385#discussion_r347638277
X-GitHub-Login: choas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sapmachine/default.nix b/pkgs/development/compilers/sapmachine/default.nix
> @@ -0,0 +1,58 @@
> +{ stdenv, fetchurl, unzip }:
> +
> +let
> +  version = "13.0.1";
> +  #version = "11.0.5";

forgot to remove version 11 lines
