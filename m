From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RFC: More common updater script implementations
Date: Mon, 09 Jan 2017 14:30:53 +0000
Message-ID: <21766.rc95164697@nixpkgs.nixlore.dev>
In-Reply-To: <21766@nixpkgs.nixlore.dev>
References: <21766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21766#discussion_r95164697
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/common-updater/update-source-version b/maintainers/scripts/common-updater/update-source-version
> @@ -0,0 +1,97 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell --pure -p bash nix coreutils gawk gnused -i bash
> +set -e
> +
> +# FIXME: It's dumb that this is needed.

Why is this needed?
