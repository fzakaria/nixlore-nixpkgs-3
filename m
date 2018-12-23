From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: 2.6.1 -> 2.8.0
Date: Sun, 23 Dec 2018 22:12:28 +0000
Message-ID: <52738.rc243777308@nixpkgs.nixlore.dev>
In-Reply-To: <52738.rc243776182@nixpkgs.nixlore.dev>
References: <52738@nixpkgs.nixlore.dev> <52738.rc243776182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52738#discussion_r243777308
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rmlint/blkid-hack.patch b/pkgs/tools/misc/rmlint/blkid-hack.patch
> @@ -0,0 +1,18 @@
> [...]
> +--- a/lib/utilities.c
> ++++ b/lib/utilities.c
> +@@ -76,7 +76,7 @@
> + #endif
> +
> + #if HAVE_BLKID
> +-#include <blkid/blkid.h>
> ++#include <blkid.h>

I fixed the build already.
