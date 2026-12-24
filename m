From: "SteveWinst10" <SteveWinst10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cisco-packet-tracer_9: 9.0.1 -> 9.2.0
Date: Thu, 24 Dec 2026 20:26:55 +0000
Message-ID: <606515.rc5049961517@nixpkgs.nixlore.dev>
In-Reply-To: <606515.rc5046301723@nixpkgs.nixlore.dev>
References: <606515@nixpkgs.nixlore.dev> <606515.rc5046301723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606515#discussion_r5049961517
X-GitHub-Login: SteveWinst10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix b/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
> @@ -20,9 +20,9 @@ appimageTools.wrapType2 (finalAttrs: {
> [...]
>          sources = {
> -          "9.0.1" = {
> -            name = "CiscoPacketTracer_901_Ubuntu_64bit.deb";
> -            hash = "sha256-NoPdh+d5iFNyrpo1wabllNEvST5knnxpdAhynBRZR5s=";
> +          "9.2.0" = {
> +            name = "CiscoPacketTracer_920_Ubuntu_64bit.deb";
> +            hash = "sha256-vAr2GLLZC164n7FGFi70WE8IvsdP1j7V6nCouh+dkB0=";
>            };

Thanks for the speedy review. Applied your suggestion, it does seem like a good idea to allow people to get the update finished without having to download the .deb.
