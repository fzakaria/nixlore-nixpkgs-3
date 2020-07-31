From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qjoypad: 4.1.0 -> 4.3.0
Date: Fri, 31 Jul 2020 18:04:53 +0000
Message-ID: <74330.rc463755002@nixpkgs.nixlore.dev>
In-Reply-To: <74330.patch.f0d25fee1158@nixpkgs.nixlore.dev>
References: <74330@nixpkgs.nixlore.dev> <74330.patch.f0d25fee1158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74330#discussion_r463755002
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qjoypad/default.nix b/pkgs/tools/misc/qjoypad/default.nix
> @@ -32,9 +32,9 @@ stdenv.mkDerivation rec {
>        of gaming devices in Linux, and makes the Linux gaming
>        experience just a little bit nicer.
>      '';
> -    homepage = "http://qjoypad.sourceforge.net";
> -    license = stdenv.lib.licenses.gpl2;
> -    maintainers = with stdenv.lib.maintainers; [ astsmtl ];
> -    platforms = with stdenv.lib.platforms; linux;
> +    homepage = https://github.com/panzi/qjoypad;

rfc 45
```suggestion
    homepage = "https://github.com/panzi/qjoypad";
```
