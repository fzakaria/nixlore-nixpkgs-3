From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-uboot: Init
Date: Mon, 02 Apr 2018 17:51:23 +0000
Message-ID: <38342.rc178602780@nixpkgs.nixlore.dev>
In-Reply-To: <38342.rc178591781@nixpkgs.nixlore.dev>
References: <38342@nixpkgs.nixlore.dev> <38342.rc178591781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38342#discussion_r178602780
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi-uboot/builder.sh b/nixos/modules/system/boot/loader/raspberrypi-uboot/builder.sh
> @@ -0,0 +1,24 @@
> +#! @bash@/bin/sh -e
> +
> +# Delete old boot folder content
> +rm -rf /boot/*

Yeah, I also thought about that. I could first write all the files to a temporary directory and then swap these directories. Or do you have any better idea.
