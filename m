From: "Eschguy" <Eschguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pocket-id: 2.19.3 -> 3.2.0
Date: Mon, 14 Dec 2026 14:51:21 +0000
Message-ID: <600960.rc4914871952@nixpkgs.nixlore.dev>
In-Reply-To: <600960.rc4914426779@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev> <600960.rc4914426779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960#discussion_r4914871952
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214145121.z2QTXZafOL22h6DDd7x842HI8v3BpwACzENqB8CoNOs@z>

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -4,7 +4,7 @@
>    buildGoModule,
>    stdenvNoCC,
>    nodejs,
> -  pnpm_11,
> +  pnpm,

I couldn't get it to build on 11, but it builds with the 12.9 that pnpm defaults to with nixpkgs.
