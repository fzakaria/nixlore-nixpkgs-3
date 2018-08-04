From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add missing licenses
Date: Sat, 04 Aug 2018 14:05:44 +0000
Message-ID: <44358.rc207709420@nixpkgs.nixlore.dev>
In-Reply-To: <44358.rc207363556@nixpkgs.nixlore.dev>
References: <44358@nixpkgs.nixlore.dev> <44358.rc207363556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44358#discussion_r207709420
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -2526,6 +2526,7 @@ let
>      nativeBuildInputs = [ pkgconfig ];
>      buildInputs = [ libX11 xproto ];
>      meta.platforms = stdenv.lib.platforms.unix;
> +    meta.license = stdenv.lib.licenses.mit;

Thank you. Should be fixed now.
