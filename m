From: "bahrom04" <bahrom04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: fix dead homepages
Date: Tue, 29 Dec 2026 04:48:31 +0000
Message-ID: <608802.rc5082003022@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802#discussion_r5082003022
X-GitHub-Login: bahrom04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229044831.-KYZh51emXGkSM5BCsF-T-Sv2RlJoAVNnRJ_uZR9UXQ@z>

> diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
> @@ -46,7 +46,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      description = "For uzbek state web identity proving & key signing";
>      mainProgram = "e-imzo";
>      platforms = with lib.platforms; linux ++ darwin;
> -    homepage = "https://e-imzo.soliq.uz";

This link is working? 

![image](https://github.com/user-attachments/assets/b85d7bd2-65b5-4df8-bde9-28cc5cb218b0)
