From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptask: init at 1.0.0
Date: Fri, 24 Feb 2017 10:22:09 +0000
Message-ID: <23062.rc102914900@nixpkgs.nixlore.dev>
In-Reply-To: <23062.patch.ea27b15d0e84@nixpkgs.nixlore.dev>
References: <23062@nixpkgs.nixlore.dev> <23062.patch.ea27b15d0e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23062#discussion_r102914900
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ptask/tw-version.patch b/pkgs/applications/misc/ptask/tw-version.patch
> @@ -0,0 +1,11 @@
> +--- a/src/tw.c	2017-02-21 22:56:19.289037608 +0100
> ++++ b/src/tw.c	2017-02-21 22:57:04.726814256 +0100
> +@@ -116,7 +116,7 @@
> + 	    || !strcmp(ver, "2.3.0")
> + 	    || !strcmp(ver, "2.4.0")
> + 	    || !strcmp(ver, "2.4.1")
> +-	    || !strcmp(ver, "2.5.0"))
> ++	    || !strcmp(ver, "2.5.1"))

I can see why we need this patch, but I would really opt for contributing this upstream as well... I'm not sure why there is still the `2.5.0` version in here... Maybe both work? Have you tested it?
