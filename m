From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add mono support
Date: Thu, 07 Jan 2021 03:37:18 +0000
Message-ID: <88006.rc553091275@nixpkgs.nixlore.dev>
In-Reply-To: <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
References: <88006@nixpkgs.nixlore.dev> <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88006#discussion_r553091275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/generate-mono-deps.sh b/pkgs/development/tools/godot/generate-mono-deps.sh
> @@ -0,0 +1,56 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p coreutils dotnet-sdk nix jq
> +# Script to generate the mono-deps.nix file.
> +set -e

```suggestion
set -eo pipefail
```
