From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pocket-id: 2.19.3 -> 3.2.0
Date: Mon, 14 Dec 2026 16:29:21 +0000
Message-ID: <600960.rc4916375163@nixpkgs.nixlore.dev>
In-Reply-To: <600960.rc4914426779@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev> <600960.rc4914426779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960#discussion_r4916375163
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214162921.13SJ8O5n7t7OByfK1PG_15gKtRslY-eY1eoTAV7b8bg@z>

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -4,7 +4,7 @@
>    buildGoModule,
>    stdenvNoCC,
>    nodejs,
> -  pnpm_11,
> +  pnpm,

Okay, can reproduce the build failure. I assume this is because something was added/fixed in 11.28.x that makes dependencies behave slightly differently.
