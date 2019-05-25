From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonist: init at 0.1
Date: Sat, 25 May 2019 10:26:51 +0000
Message-ID: <62030.rc287558515@nixpkgs.nixlore.dev>
In-Reply-To: <62030.rc287557969@nixpkgs.nixlore.dev>
References: <62030@nixpkgs.nixlore.dev> <62030.rc287557969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62030#discussion_r287558515
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/harmonist/default.nix b/pkgs/games/harmonist/default.nix
> @@ -0,0 +1,34 @@
> +{stdenv, fetchurl, buildGoPackage}:
> +
> +buildGoPackage rec {
> +
> +  pname = "harmonist-${version}";

Oh, I got it. Thanks :)
