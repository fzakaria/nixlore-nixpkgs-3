From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xterm: wrap UTF and KOI8R scripts properly
Date: Mon, 14 Dec 2026 23:20:01 +0000
Message-ID: <485982.rc4921768569@nixpkgs.nixlore.dev>
In-Reply-To: <485982.patch.ccc3d2d2dd9e@nixpkgs.nixlore.dev>
References: <485982@nixpkgs.nixlore.dev> <485982.patch.ccc3d2d2dd9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485982#discussion_r4921768569
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214232001.9BTx5Iwi9kVYCAzzoVKaETxJHSr1FBobWvFqSDkbrVE@z>

> diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
> @@ -42,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper
>      pkg-config
>      fontconfig
> +    patsh

TIL
