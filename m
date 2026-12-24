From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notion-app: (linux) init at 7.49.0
Date: Thu, 24 Dec 2026 07:44:11 +0000
Message-ID: <606056.rc5043613632@nixpkgs.nixlore.dev>
In-Reply-To: <606056.patch.541d3ad7eaed@nixpkgs.nixlore.dev>
References: <606056@nixpkgs.nixlore.dev> <606056.patch.541d3ad7eaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606056#discussion_r5043613632
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-app/darwin/package.nix b/pkgs/by-name/no/notion-app/darwin/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  unzip,
> +  meta ? { },
> +  updateScript ? ./update.mjs,

`updateScript` should not be a parameter; it is fixed.
