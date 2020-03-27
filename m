From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/azure: improve azure module, add new maintainer scripts/examples/demo
Date: Fri, 27 Mar 2020 20:04:41 +0000
Message-ID: <78827.rc399510832@nixpkgs.nixlore.dev>
In-Reply-To: <78827.patch.8c1d507a14b9@nixpkgs.nixlore.dev>
References: <78827@nixpkgs.nixlore.dev> <78827.patch.8c1d507a14b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78827#discussion_r399510832
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/azure-new/upload-image.sh b/nixos/maintainers/scripts/azure-new/upload-image.sh
> @@ -0,0 +1,58 @@
> +#!/usr/bin/env bash
> +set -euo pipefail
> +set -x
> +
> +attr="${1:-"azbasic"}"

idk what's going on here, but this variable isn't used. I need to fix this up.
