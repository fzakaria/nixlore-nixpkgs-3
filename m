From: "thefenriswolf" <thefenriswolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tensorman: init at 0.1.0
Date: Fri, 15 Nov 2019 11:27:07 +0000
Message-ID: <73452.rc346779920@nixpkgs.nixlore.dev>
In-Reply-To: <73452.rc346779102@nixpkgs.nixlore.dev>
References: <73452@nixpkgs.nixlore.dev> <73452.rc346779102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73452#discussion_r346779920
X-GitHub-Login: thefenriswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tensorman/default.nix b/pkgs/tools/misc/tensorman/default.nix
> @@ -0,0 +1,26 @@
> +#{ pkgconfig, stdenv, rustPlatform, rustc, cargo, docker, openssl, fetchzip }:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "tensorman-${version}";
> +  version = "0.1.0";
> +
> + src = fetchzip{

not possible as they do not track their releases on github yet
