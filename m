From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_colord-gtk:_0.1.26_=E2=86=92_0.2.0?=
Date: Sun, 27 Oct 2019 21:16:01 +0000
Message-ID: <72104.rc339364309@nixpkgs.nixlore.dev>
In-Reply-To: <72104.patch.509a1e0b7874@nixpkgs.nixlore.dev>
References: <72104@nixpkgs.nixlore.dev> <72104.patch.509a1e0b7874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72104#discussion_r339364309
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colord-gtk/default.nix b/pkgs/tools/misc/colord-gtk/default.nix
> @@ -1,19 +1,55 @@
> [...]
> +  ];
>  
> -  meta = {
> -    homepage = http://www.freedesktop.org/software/colord/intro.html;
> -    license = stdenv.lib.licenses.lgpl2Plus;
> -    platforms = stdenv.lib.platforms.linux;
> +  meta = with stdenv.lib; {
> +    homepage = "http://www.freedesktop.org/software/colord/intro.html";

```suggestion
    homepage = "https://www.freedesktop.org/software/colord/intro.html";
```
