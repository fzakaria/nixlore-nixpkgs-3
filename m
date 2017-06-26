From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 18:02:46 +0000
Message-ID: <26805.rc124078174@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124078174
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv
>  , fetchurl, alsaLib
> -, buildPlatform, hostPlatform
> +, hostPlatform

If this is meant as an example of how stuff is done, perhaps put a reference to some URL or man page specifying what the symbol `hostPlatform` means, since many people won't know. You can argue that you want to keep Nix elitist or something like that.
