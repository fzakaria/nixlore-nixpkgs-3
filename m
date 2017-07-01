From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvgrub_image: add package
Date: Sat, 01 Jul 2017 17:50:05 +0000
Message-ID: <25724.rc125166150@nixpkgs.nixlore.dev>
In-Reply-To: <25724.patch.55208cc2e18b@nixpkgs.nixlore.dev>
References: <25724@nixpkgs.nixlore.dev> <25724.patch.55208cc2e18b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25724#discussion_r125166150
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/pvgrub_image/configs/grub.cfg b/pkgs/tools/misc/grub/pvgrub_image/configs/grub.cfg
> @@ -0,0 +1,9 @@
> +if search -s -f /boot/grub/grub.cfg ; then
> +	echo "Reading (${root})/boot/grub/grub.cfg"

The parentheses and ${root} might make sense in a larger context, but they don't to me in this small context.
