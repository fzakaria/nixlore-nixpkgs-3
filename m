From: "otakutyrant" <otakutyrant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libass: enable libunibreak
Date: Mon, 21 Dec 2026 02:13:41 +0000
Message-ID: <600841.rc4996319599@nixpkgs.nixlore.dev>
In-Reply-To: <600841.rc4993142201@nixpkgs.nixlore.dev>
References: <600841@nixpkgs.nixlore.dev> <600841.rc4993142201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600841#discussion_r4996319599
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libass/package.nix b/pkgs/by-name/li/libass/package.nix
> @@ -44,20 +46,15 @@ stdenv.mkDerivation (finalAttrs: {
>      freetype
>      fribidi
>      harfbuzz
> +    libunibreak
>    ]
>    ++ lib.optional fontconfigSupport fontconfig;

Done.
