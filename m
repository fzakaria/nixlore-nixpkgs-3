From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 11 Jan 2019 00:32:00 +0000
Message-ID: <53782.rc246970551@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.bc820fa1e4d8@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.bc820fa1e4d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r246970551
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/google-music-scripts/default.nix b/pkgs/tools/audio/google-music-scripts/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, python3 }:
> +
> +let click6 = python3.pkgs.callPackage ./click6 { };

I'd do `python3.pkgs.callPackage` for `google-music-scripts` as well since it's only for python 3.
