From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitlbee-discord: init at 2017-12-27
Date: Sun, 31 Dec 2017 15:28:34 +0000
Message-ID: <33212.rc159142395@nixpkgs.nixlore.dev>
In-Reply-To: <33212.patch.6ae70046d60d@nixpkgs.nixlore.dev>
References: <33212@nixpkgs.nixlore.dev> <33212.patch.6ae70046d60d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33212#discussion_r159142395
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-discord/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-discord/default.nix
> @@ -0,0 +1,29 @@
> +{ fetchurl, fetchFromGitHub, stdenv, bitlbee, autoreconfHook, pkgconfig, glib }:

`fetchurl` is unused
