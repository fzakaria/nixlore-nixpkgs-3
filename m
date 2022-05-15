From: "radraw" <radraw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qjoypad: 4.1.0 -> 4.3.0
Date: Sun, 15 May 2022 03:52:30 +0000
Message-ID: <74330.rc873104799@nixpkgs.nixlore.dev>
In-Reply-To: <74330.rc598216416@nixpkgs.nixlore.dev>
References: <74330@nixpkgs.nixlore.dev> <74330.rc598216416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74330#discussion_r873104799
X-GitHub-Login: radraw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qjoypad/default.nix b/pkgs/tools/misc/qjoypad/default.nix
> @@ -32,9 +32,9 @@ stdenv.mkDerivation rec {
> [...]
>        experience just a little bit nicer.
>      '';
> -    homepage = "http://qjoypad.sourceforge.net";
> -    license = lib.licenses.gpl2;
> -    maintainers = with lib.maintainers; [ astsmtl ];
> -    platforms = with lib.platforms; linux;
> +    homepage = "https://github.com/panzi/qjoypad";
> +    license = licenses.gpl2;

This project has GPL 2.0 license as I see, so I would assume GPL 2.0 only.
