From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boohu: init at 0.10.0
Date: Wed, 10 Oct 2018 02:02:01 +0000
Message-ID: <47381.rc223916639@nixpkgs.nixlore.dev>
In-Reply-To: <47381.rc222273369@nixpkgs.nixlore.dev>
References: <47381@nixpkgs.nixlore.dev> <47381.rc222273369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47381#discussion_r223916639
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/boohu/default.nix b/pkgs/games/boohu/default.nix
> @@ -0,0 +1,38 @@
> +{stdenv, lib, fetchurl, buildGoPackage, ansiTag ? false}:

I agree with you. PR is [here](https://github.com/NixOS/nixpkgs/pull/48138) :sunglasses:
