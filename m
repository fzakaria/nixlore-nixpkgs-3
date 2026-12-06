From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git,chameleon-gnupg}: update
Date: Sun, 06 Dec 2026 13:20:35 +0000
Message-ID: <598119.rc4816939383@nixpkgs.nixlore.dev>
In-Reply-To: <598119.patch.ab56815c1cac@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.patch.ab56815c1cac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r4816939383
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206132035._DcaWn_rBSs_OofSSlyi9-8T0Gzy0x5CWV_w_ls2CwE@z>

> diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
> @@ -83,7 +83,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      description = "Sequoia's reimplementation of the GnuPG interface";
>      homepage = "https://gitlab.com/sequoia-pgp/sequoia-chameleon-gnupg";
>      license = lib.licenses.gpl3Plus;
> -    maintainers = with lib.maintainers; [ nickcao ];
> +    maintainers = with lib.maintainers; [
> +      nickcao
> +      anish

Welcome aboard!
