From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua generate nix packages from luarocks
Date: Sun, 03 Feb 2019 05:28:22 +0000
Message-ID: <54978.rc253288005@nixpkgs.nixlore.dev>
In-Reply-To: <54978.rc252566066@nixpkgs.nixlore.dev>
References: <54978@nixpkgs.nixlore.dev> <54978.rc252566066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54978#discussion_r253288005
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
> @@ -0,0 +1,121 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -p nix-prefetch-scripts luarocks-nix -i bash
> +
> +# You'll likely want to use
> +# ``
> +# nixpkgs $ maintainers/scripts/update-luarocks-packages.sh > pkgs/development/lua-modules/generated-packages.nix

fixed
