From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.developer-disk-image: fix license
Date: Wed, 23 Dec 2026 20:31:49 +0000
Message-ID: <606600.rc5038261929@nixpkgs.nixlore.dev>
In-Reply-To: <606600.patch.df5ae755fb3e@nixpkgs.nixlore.dev>
References: <606600@nixpkgs.nixlore.dev> <606600.patch.df5ae755fb3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606600#discussion_r5038261929
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223203149.N25Q2vLTYt6EzfZ4tfj9FS_z52SgTcqU5clmHzk4SOw@z>

> diff --git a/pkgs/development/python-modules/developer-disk-image/default.nix b/pkgs/development/python-modules/developer-disk-image/default.nix
> @@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
>      changelog = "https://github.com/doronz88/DeveloperDiskImage/releases/tag/v${finalAttrs.version}";
>      description = "Download DeveloperDiskImage ans Personalized images from GitHub";
>      homepage = "https://github.com/doronz88/DeveloperDiskImage";
> -    license = lib.licenses.gpl3Plus;
> +    license = lib.licenses.mit;
>      mainProgram = "developer_disk_image";

This mainProgram also seems stale
