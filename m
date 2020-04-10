From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nerdfonts: make it easier to configure and build
Date: Fri, 10 Apr 2020 08:48:33 +0000
Message-ID: <84858.rc406666954@nixpkgs.nixlore.dev>
In-Reply-To: <84858.rc406531189@nixpkgs.nixlore.dev>
References: <84858@nixpkgs.nixlore.dev> <84858.rc406531189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84858#discussion_r406666954
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts/create-shas.sh b/pkgs/data/fonts/nerdfonts/create-shas.sh
> @@ -0,0 +1,68 @@
> +#!/usr/bin/env bash
> +
> +# NOTE: Before running this script, please make sure this list is up-to-date -
> +# meaning there are no new fonts they provide
> +
> +nerdfonts_version="2.1.0"

I improved the script even further - it updates the version in a `version.nix` after it retrieves the latest version from their releases page.
