From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion: 3-2019050101 -> 4.0.0
Date: Thu, 07 Nov 2019 09:51:14 +0000
Message-ID: <70610.rc343560446@nixpkgs.nixlore.dev>
In-Reply-To: <70610.patch.c0ef7406f124@nixpkgs.nixlore.dev>
References: <70610@nixpkgs.nixlore.dev> <70610.patch.c0ef7406f124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70610#discussion_r343560446
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/notion/default.nix b/pkgs/applications/window-managers/notion/default.nix
> @@ -1,39 +1,32 @@
> [...]
> -    description = "Tiling tabbed window manager, follow-on to the ion window manager";
> -    homepage = http://notion.sourceforge.net;
> +    description = "Tiling tabbed window manager";
> +    homepage = https://notionwm.net;
>      platforms = platforms.linux;
> -    license   = licenses.notion_lgpl;
> +    license   = licenses.lgpl21;
>      maintainers = with maintainers; [jfb];

Would you like to be a maintainer? (That'd be really cool, since you're the main author of Notion :))
