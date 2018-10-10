From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boohu: init at 0.10.0
Date: Wed, 10 Oct 2018 00:16:53 +0000
Message-ID: <47381.rc223903681@nixpkgs.nixlore.dev>
In-Reply-To: <47381.rc222273369@nixpkgs.nixlore.dev>
References: <47381@nixpkgs.nixlore.dev> <47381.rc222273369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47381#discussion_r223903681
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/boohu/default.nix b/pkgs/games/boohu/default.nix
> @@ -0,0 +1,38 @@
> +{stdenv, lib, fetchurl, buildGoPackage, ansiTag ? false}:

I am still not convinced we need both versions.
