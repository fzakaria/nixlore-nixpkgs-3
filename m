From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zingo-pc: init at 3.1.1-210
Date: Fri, 13 Nov 2026 17:32:48 +0000
Message-ID: <541239.rc4566559473@nixpkgs.nixlore.dev>
In-Reply-To: <541239.patch.74112d48789a@nixpkgs.nixlore.dev>
References: <541239@nixpkgs.nixlore.dev> <541239.patch.74112d48789a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541239#discussion_r4566559473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113173248.VkGwTZ6bHhAXnf61ezLOSGnBeBC7CeM-bpcbRwMWiSw@z>

> diff --git a/pkgs/by-name/zi/zingo-pc/package.nix b/pkgs/by-name/zi/zingo-pc/package.nix
> @@ -0,0 +1,192 @@
> +{
> +  lib,
> +  stdenv,
> +  rustPlatform,
> +  nodejs,
> +  electron_40,

That electron version is way to old, we already motted in 42.
