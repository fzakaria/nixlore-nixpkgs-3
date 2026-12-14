From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pocket-id: 2.19.3 -> 3.2.0
Date: Mon, 14 Dec 2026 14:21:18 +0000
Message-ID: <600960.rc4914426779@nixpkgs.nixlore.dev>
In-Reply-To: <600960.patch.4cd0337bad59@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev> <600960.patch.4cd0337bad59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960#discussion_r4914426779
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214142118.d0IroxzxvniMjL2kbzh9LSFotPpPkGOjTFgIHy6Fa_0@z>

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -4,7 +4,7 @@
>    buildGoModule,
>    stdenvNoCC,
>    nodejs,
> -  pnpm_11,
> +  pnpm,

Why unpin pnpm? [Upstream still appears to use pnpm 11](https://github.com/pocket-id/pocket-id/blob/v3.1.0/package.json#L19)
