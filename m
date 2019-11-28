From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qjoypad: 4.1.0 -> 4.3.0
Date: Thu, 28 Nov 2019 04:14:59 +0000
Message-ID: <74330.rc351586528@nixpkgs.nixlore.dev>
In-Reply-To: <74330.patch.f0d25fee1158@nixpkgs.nixlore.dev>
References: <74330@nixpkgs.nixlore.dev> <74330.patch.f0d25fee1158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74330#discussion_r351586528
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qjoypad/default.nix b/pkgs/tools/misc/qjoypad/default.nix
> @@ -32,7 +31,7 @@ stdenv.mkDerivation rec {
>        of gaming devices in Linux, and makes the Linux gaming
>        experience just a little bit nicer.
>      '';
> -    homepage = http://qjoypad.sourceforge.net;
> +    homepage = https://github.com/panzi/qjoypad;
>      license = stdenv.lib.licenses.gpl2;
>      maintainers = with stdenv.lib.maintainers; [ astsmtl ];
>      platforms = with stdenv.lib.platforms; linux;

```suggestion
    platforms = with platforms; linux;
```
