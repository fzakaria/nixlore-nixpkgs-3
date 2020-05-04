From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Mon, 04 May 2020 11:32:42 +0000
Message-ID: <86699.rc419371675@nixpkgs.nixlore.dev>
In-Reply-To: <86699.patch.1c8851e1889f@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev> <86699.patch.1c8851e1889f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#discussion_r419371675
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/regenerate-hackage-packages.sh b/maintainers/scripts/regenerate-hackage-packages.sh
> @@ -0,0 +1,12 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p coreutils
> +set -euxo pipefail

The message body of the PR says that this still needs documentation, and I agree.

It would be nice to have a couple sentences at the top of this script (and `update-hackage-packages.sh`)  describing what it does, why it is used, who normally uses it, etc.
