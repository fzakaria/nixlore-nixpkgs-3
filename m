From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Wed, 03 Oct 2018 18:17:38 +0000
Message-ID: <47697.rc222415038@nixpkgs.nixlore.dev>
In-Reply-To: <47697.rc222362728@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev> <47697.rc222362728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#discussion_r222415038
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.xml b/nixos/doc/manual/installation/installing-usb.xml
> @@ -9,13 +9,12 @@
>    For systems without CD drive, the NixOS live CD can be booted from a USB
>    stick. You can use the <command>dd</command> utility to write the image:
>    <command>dd if=<replaceable>path-to-image</replaceable>
> -  of=<replaceable>/dev/sdb</replaceable></command>. Be careful about specifying
> +  of=<replaceable>/dev/sdX</replaceable></command>. Be careful about specifying
>    the correct drive; you can use the <command>lsblk</command> command to get a

At least sdX doesn't normally exist.
