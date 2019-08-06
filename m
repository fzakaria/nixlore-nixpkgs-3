From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgpool: 3.4.14 -> 4.0.5
Date: Tue, 06 Aug 2019 20:17:21 +0000
Message-ID: <66224.rc311255116@nixpkgs.nixlore.dev>
In-Reply-To: <66224.rc311229542@nixpkgs.nixlore.dev>
References: <66224@nixpkgs.nixlore.dev> <66224.rc311229542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66224#discussion_r311255116
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/pgpool/pgpool.patch b/pkgs/servers/sql/pgpool/pgpool.patch
> @@ -0,0 +1,33 @@
> [...]
> +index a24cad85..ae29554e 100644
> +--- a/src/watchdog/wd_lifecheck.c
> ++++ b/src/watchdog/wd_lifecheck.c
> +@@ -26,6 +26,7 @@
> + #include <ctype.h>
> + #include <time.h>
> + #include <string.h>
> ++#include <stdint.h>

When I was upgrading, I started without any patches and it failed to compile. Perhaps my version of nixpkgs was slightly outdated? When did that change?
