From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: reinit at 1.0.8
Date: Thu, 08 Jun 2017 16:19:28 +0000
Message-ID: <23985.rc120934025@nixpkgs.nixlore.dev>
In-Reply-To: <23985.patch.fef784d09f91@nixpkgs.nixlore.dev>
References: <23985@nixpkgs.nixlore.dev> <23985.patch.fef784d09f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23985#discussion_r120934025
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
> @@ -1,4 +1,4 @@
> -{ callPackage, pkgs }:
> +{ callPackage, openssl_1_1_0, boost163, pkgs }:

Non-critical comment: since the `openssl_1_1_0` and `boost163` args are only used by the `zcash` package why not use the attributes in `pkgs` instead?
