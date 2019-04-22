From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin.deepin-mutter: fix paths related to plugins and desktop files
Date: Mon, 22 Apr 2019 01:34:17 +0000
Message-ID: <59939.rc277189519@nixpkgs.nixlore.dev>
In-Reply-To: <59939.patch.d5a188d4d6e2@nixpkgs.nixlore.dev>
References: <59939@nixpkgs.nixlore.dev> <59939.patch.d5a188d4d6e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59939#discussion_r277189519
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-mutter/deepin-mutter.plugins-dir.patch b/pkgs/desktops/deepin/deepin-mutter/deepin-mutter.plugins-dir.patch
> @@ -0,0 +1,34 @@
> +From ca79d214ae9845758a57d4b77a1bc7f478b531a3 Mon Sep 17 00:00:00 2001
> +From: =?UTF-8?q?Jos=C3=A9=20Romildo=20Malaquias?= <malaquias@gmail.com>
> +Date: Sat, 20 Apr 2019 00:28:47 -0300
> +Subject: [PATCH] Get plugins dir from environment variable

I think I read that deepin will use `deepin-mutter` if the system has low resources?
