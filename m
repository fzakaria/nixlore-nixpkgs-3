From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vim plugins n grammar
Date: Wed, 05 Oct 2016 08:04:15 +0000
Message-ID: <19244.rc81919435@nixpkgs.nixlore.dev>
In-Reply-To: <19244.patch.9c490f9428d9@nixpkgs.nixlore.dev>
References: <19244@nixpkgs.nixlore.dev> <19244.patch.9c490f9428d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19244#discussion_r81919435
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/languagetool/default.nix b/pkgs/tools/text/languagetool/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, lib, fetchurl, writeScriptBin, unzip, jdk, ... }:

Please remove the ellipsis (`...`). And `writeBinScript` is not used, right?
