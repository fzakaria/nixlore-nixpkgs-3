From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nerdfonts: make it easier to configure and build
Date: Fri, 10 Apr 2020 08:31:56 +0000
Message-ID: <84858.rc406661189@nixpkgs.nixlore.dev>
In-Reply-To: <84858.rc406615135@nixpkgs.nixlore.dev>
References: <84858@nixpkgs.nixlore.dev> <84858.rc406615135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84858#discussion_r406661189
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts/default.nix b/pkgs/data/fonts/nerdfonts/default.nix
> @@ -1,35 +1,69 @@
> -{ stdenv, fetchFromGitHub, which, withFont ? "" }:
> +{ stdenv
> +, fetchurl
> +, lib
> +, unzip
> +, breakpointHook

Right, thanks.
