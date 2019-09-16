From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-syzygy: init at 1.0.1
Date: Mon, 16 Sep 2019 11:26:00 +0000
Message-ID: <67353.rc324622811@nixpkgs.nixlore.dev>
In-Reply-To: <67353.patch.1477e101e346@nixpkgs.nixlore.dev>
References: <67353@nixpkgs.nixlore.dev> <67353.patch.1477e101e346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67353#discussion_r324622811
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/system-syzygy/default.nix b/pkgs/games/system-syzygy/default.nix
> @@ -0,0 +1,43 @@
> +{stdenv, rustPlatform, fetchFromGitHub, fetchurl, SDL2, makeWrapper, makeDesktopItem}:

Could you replace `stdenv` by `lib` and `stdenv.lib` by `lib` below
