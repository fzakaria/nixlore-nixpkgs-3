From: "ngerstle-cognite" <ngerstle-cognite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dapper: init at v0.4.1
Date: Fri, 31 May 2019 10:39:31 +0000
Message-ID: <62289.rc289340266@nixpkgs.nixlore.dev>
In-Reply-To: <62289.rc289337150@nixpkgs.nixlore.dev>
References: <62289@nixpkgs.nixlore.dev> <62289.rc289337150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62289#discussion_r289340266
X-GitHub-Login: ngerstle-cognite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dapper/default.nix b/pkgs/development/tools/dapper/default.nix
> @@ -0,0 +1,28 @@
> +{ buildGoPackage
> +, lib
> +, fetchFromGitHub
> +, fetchpatch
> +}:
> +
> +buildGoPackage rec {
> +  name = "dapper-${version}";

updated
