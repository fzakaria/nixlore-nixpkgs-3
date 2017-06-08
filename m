From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: reinit at 1.0.8
Date: Thu, 08 Jun 2017 16:22:41 +0000
Message-ID: <23985.rc120934764@nixpkgs.nixlore.dev>
In-Reply-To: <23985.rc120837029@nixpkgs.nixlore.dev>
References: <23985@nixpkgs.nixlore.dev> <23985.rc120837029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23985#discussion_r120934764
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/zcash/librustzcash/default.nix b/pkgs/applications/altcoins/zcash/librustzcash/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "librustzcash";

It might be nice to include the `version` in the `name`...
