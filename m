From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvgrub_image: add package
Date: Wed, 05 Jul 2017 11:40:06 +0000
Message-ID: <25724.rc125620128@nixpkgs.nixlore.dev>
In-Reply-To: <25724.rc125166150@nixpkgs.nixlore.dev>
References: <25724@nixpkgs.nixlore.dev> <25724.rc125166150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25724#discussion_r125620128
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/pvgrub_image/configs/grub.cfg b/pkgs/tools/misc/grub/pvgrub_image/configs/grub.cfg
> @@ -0,0 +1,9 @@
> +if search -s -f /boot/grub/grub.cfg ; then
> +	echo "Reading (${root})/boot/grub/grub.cfg"

Why are there two paths to read grub.cfg from? One is /boot/grub/grub.cfg. If we only use one, eliminate one please.
