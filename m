From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-desktop: (linux) init at 7.49.0
Date: Sat, 26 Dec 2026 06:20:40 +0000
Message-ID: <606855.rc5059182111@nixpkgs.nixlore.dev>
In-Reply-To: <606855.rc5057186267@nixpkgs.nixlore.dev>
References: <606855@nixpkgs.nixlore.dev> <606855.rc5057186267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606855#discussion_r5059182111
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226062040.BlJUEbgJXGlY93m5Ek4Brct_X2iPZO7TswZyiOPcCCg@z>

> diff --git a/pkgs/by-name/no/notion-desktop/linux/source.json b/pkgs/by-name/no/notion-desktop/linux/source.json
> @@ -0,0 +1,13 @@
> +{
> +  "version": "7.49.0",
> +  "architectures": {
> +    "x86_64": {
> +      "url": "https://app.linux-packages.notion.com/flathub/7.49.0/notion-desktop-7.49.0-linux-x86_64-20f1aa554f5a.tar.gz",

I was curious how official FlatHub found tgz, so I came across this.
I found it by https://github.com/flathub/com.notion.app.desktop.notion/blob/8369364ac288fb217f4c419b89509bbbd5831641/com.notion.app.desktop.notion.yaml#L32
