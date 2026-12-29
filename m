From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: fix dead homepages
Date: Tue, 29 Dec 2026 04:57:59 +0000
Message-ID: <608802.rc5082062488@nixpkgs.nixlore.dev>
In-Reply-To: <608802.rc5082003022@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev> <608802.rc5082003022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802#discussion_r5082062488
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229045759.9kfvQIZ_AsA4idTdodTmUb3BcDyfmylnXz3qUW7ZNHc@z>

> diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
> @@ -46,7 +46,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      description = "For uzbek state web identity proving & key signing";
>      mainProgram = "e-imzo";
>      platforms = with lib.platforms; linux ++ darwin;
> -    homepage = "https://e-imzo.soliq.uz";

It seems to hang for me, so I thought it was broken. Will add back, but I just tried another from a different geography and same issue.
