From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_syncthingtray:_2.1.7_=E2=86=92_2.1.10?=
Date: Sun, 13 Dec 2026 15:55:16 +0000
Message-ID: <601889.rc4904911328@nixpkgs.nixlore.dev>
In-Reply-To: <601889.patch.4c4848f29280@nixpkgs.nixlore.dev>
References: <601889@nixpkgs.nixlore.dev> <601889.patch.4c4848f29280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601889#discussion_r4904911328
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213155516.J0YYVXEFV_ZZqfSNNXD03xOa8MBsrXMh2Nd6eY8wAHM@z>

> diff --git a/pkgs/by-name/sy/syncthingtray/package.nix b/pkgs/by-name/sy/syncthingtray/package.nix
> @@ -68,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
>      kdePackages.wrapQtAppsHook
>      cmake
>      kdePackages.qttools
> +    perl

Surprising.. What for?
