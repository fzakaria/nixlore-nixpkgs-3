From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldgallery: init at 2.0
Date: Fri, 01 Jan 2021 15:32:36 +0000
Message-ID: <86599.rc550778841@nixpkgs.nixlore.dev>
In-Reply-To: <86599.rc550492764@nixpkgs.nixlore.dev>
References: <86599@nixpkgs.nixlore.dev> <86599.rc550492764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86599#discussion_r550778841
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ldgallery/compiler/generate.sh b/pkgs/tools/graphics/ldgallery/compiler/generate.sh
> @@ -0,0 +1,14 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p cabal2nix
> +
> +# Note for maintainers: keep version in sync with the ldgallery viewer
> +TAG="v2.0"

I moved the TAG out as a parameter of the script and added some asserts to ensure that all versions are in sync.
