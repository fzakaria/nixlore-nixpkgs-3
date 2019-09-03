From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add GNOME
Date: Tue, 03 Sep 2019 03:45:36 +0000
Message-ID: <43150.rc320082213@nixpkgs.nixlore.dev>
In-Reply-To: <43150.rc320077536@nixpkgs.nixlore.dev>
References: <43150@nixpkgs.nixlore.dev> <43150.rc320077536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43150#discussion_r320082213
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.xml b/doc/languages-frameworks/gnome.xml
> @@ -0,0 +1,211 @@
> [...]
> +   <title>Icons</title>
> +
> +   <para>
> +    When an application uses icons, an icon theme should be available in
> +    <envar>XDG_DATA_DIRS</envar>. The default
> +    <link xlink:href="https://www.freedesktop.org/wiki/Software/icon-theme/">hicolor-icon-theme</link>
> +    is recommended, unless the application needs some specific icons not
> +    available in there.

It seems people add it when they're running under systems missing icon themes, and they see
* https://gitlab.gnome.org/GNOME/gtk/blob/master/gtk/gtkicontheme.c#L1861
