From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qjoypad: 4.1.0 -> 4.3.0
Date: Sun, 21 Mar 2021 03:56:57 +0000
Message-ID: <74330.rc598216416@nixpkgs.nixlore.dev>
In-Reply-To: <74330.patch.f0d25fee1158@nixpkgs.nixlore.dev>
References: <74330@nixpkgs.nixlore.dev> <74330.patch.f0d25fee1158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74330#discussion_r598216416
X-GitHub-Login: SuperSandro2000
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

gpl2Only or gpl2Plus?
