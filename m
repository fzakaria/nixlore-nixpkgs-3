From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.6.3 -> 0.6.4, mtxclient: 0.2.0 -> 0.2.1
Date: Wed, 19 Jun 2019 12:55:39 +0000
Message-ID: <63515.rc295280965@nixpkgs.nixlore.dev>
In-Reply-To: <63515.patch.0b383bdf7834@nixpkgs.nixlore.dev>
References: <63515@nixpkgs.nixlore.dev> <63515.patch.0b383bdf7834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63515#discussion_r295280965
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -1,8 +1,10 @@
>  { lib, stdenv, fetchFromGitHub
>  , cmake, cmark, lmdb, qt5, qtmacextras, mtxclient
> -, boost, spdlog, olm, pkgconfig
> +, boost, spdlog, olm, pkgconfig, nlohmann_json
>  }:
>  
> +# These hashes and revisions are based on those from here:
> +# https://github.com/Nheko-Reborn/nheko/blob/v0.6.4/deps/CMakeLists.txt#L52

Seems to be not relevant anymore, is it?
