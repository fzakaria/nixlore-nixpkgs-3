From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Wed, 03 Oct 2018 15:43:49 +0000
Message-ID: <47697.rc222362728@nixpkgs.nixlore.dev>
In-Reply-To: <47697.patch.8467dc857bd1@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev> <47697.patch.8467dc857bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#discussion_r222362728
X-GitHub-Login: timokau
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

Depending on how beginner-friendly we want to be we may want to be more specific: "Be careful about specifying the correct drive *instead of sdX*".
