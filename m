From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttfautohint: 1.7 -> 1.8.1
Date: Tue, 02 Jan 2018 12:21:02 +0000
Message-ID: <33294.rc159216914@nixpkgs.nixlore.dev>
In-Reply-To: <33294.rc159163902@nixpkgs.nixlore.dev>
References: <33294@nixpkgs.nixlore.dev> <33294.rc159163902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33294#discussion_r159216914
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ttfautohint/qt510.patch b/pkgs/tools/misc/ttfautohint/qt510.patch
> @@ -0,0 +1,11 @@
> +--- a/configure	2017-12-29 01:10:59.201970193 +0100
> ++++ b/configure	2017-12-29 01:10:40.161330131 +0100

I tried that, but it does not work. (Also crashes with `configure: error: Cannot detect Qt's version.`)
