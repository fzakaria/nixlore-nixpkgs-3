From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-firmware: enable cross compilation
Date: Fri, 28 Jun 2019 04:57:06 +0000
Message-ID: <63866.rc298452902@nixpkgs.nixlore.dev>
In-Reply-To: <63866.rc298414980@nixpkgs.nixlore.dev>
References: <63866@nixpkgs.nixlore.dev> <63866.rc298414980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63866#discussion_r298452902
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-firmware/cross.patch b/pkgs/os-specific/linux/alsa-firmware/cross.patch
> @@ -0,0 +1,347 @@
> +--- a/hdsploader/Makefile.am	2015-02-26 20:36:03.000000000 +0800

I composed this patch myself. :sweat_smile:
