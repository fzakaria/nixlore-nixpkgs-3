From: "Eschguy" <Eschguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pocket-id: 2.19.3 -> 3.2.0
Date: Mon, 14 Dec 2026 18:28:00 +0000
Message-ID: <600960.rc4918117659@nixpkgs.nixlore.dev>
In-Reply-To: <600960.rc4918022378@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev> <600960.rc4918022378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960#discussion_r4918117659
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214182800.Jb2Ebl7kynRz5XMbxcBsLyF8-s01HzoJkDaeO2DgvoE@z>

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -4,7 +4,7 @@
>    buildGoModule,
>    stdenvNoCC,
>    nodejs,
> -  pnpm_11,
> +  pnpm,

Works for me
