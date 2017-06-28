From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Wed, 28 Jun 2017 22:47:33 +0000
Message-ID: <25980.rc124675799@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.0641253ae66d@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.0641253ae66d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r124675799
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/runtests.sh b/pkgs/development/ruby-modules/runtests.sh
> @@ -0,0 +1,6 @@
> +#!/usr/bin/env bash
> +set -o xtrace
> +pwd

Just a single `pwd` output is impossible to find. Prefix it with something one can grep for or remove it.
