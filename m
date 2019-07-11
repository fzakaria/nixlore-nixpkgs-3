From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] most: 5.0.0a -> 5.1.0
Date: Thu, 11 Jul 2019 16:05:10 +0000
Message-ID: <64516.rc302625766@nixpkgs.nixlore.dev>
In-Reply-To: <64516.patch.faf842081772@nixpkgs.nixlore.dev>
References: <64516@nixpkgs.nixlore.dev> <64516.patch.faf842081772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64516#discussion_r302625766
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/most/default.nix b/pkgs/tools/misc/most/default.nix
> @@ -19,15 +20,15 @@ stdenv.mkDerivation {
> [...]
>        MOST is a powerful paging program for Unix, VMS, MSDOS, and win32
>        systems. Unlike other well-known paging programs most supports multiple
>        windows and can scroll left and right. Why settle for less?
>      '';
> -    homepage = http://www.jedsoft.org/most/index.html;
> -    license = stdenv.lib.licenses.gpl2;
> -    platforms = stdenv.lib.platforms.unix;
> +    homepage = "http://www.jedsoft.org/most/index.html";

```suggestion
    homepage = "https://www.jedsoft.org/most/index.html";
```
