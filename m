From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-desktop: init at 0.5.20
Date: Tue, 22 Dec 2026 18:22:54 +0000
Message-ID: <604161.rc5021932089@nixpkgs.nixlore.dev>
In-Reply-To: <604161.patch.2cb2f2cb7337@nixpkgs.nixlore.dev>
References: <604161@nixpkgs.nixlore.dev> <604161.patch.2cb2f2cb7337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604161#discussion_r5021932089
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222182254.8TM8BCLrtu8ga3w909FvLka7shaTUTPWmLWDT-qchhc@z>

> diff --git a/pkgs/by-name/pa/paper-desktop/update.sh b/pkgs/by-name/pa/paper-desktop/update.sh
> @@ -0,0 +1,42 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash --pure -p cacert curl yq nix
> +
> +set -euo pipefail
> +
> +cd "$(readlink -e "$(dirname "${BASH_SOURCE[0]}")")"
> +
> +base_url="https://download.todesktop.com/2601167vjw8xe"

This URL does not load
