From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-iso9660-image: produce stable GPT disk GUID
Date: Mon, 30 Dec 2019 13:33:25 +0000
Message-ID: <74174.rc361986926@nixpkgs.nixlore.dev>
In-Reply-To: <74174.rc350663312@nixpkgs.nixlore.dev>
References: <74174@nixpkgs.nixlore.dev> <74174.rc350663312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74174#discussion_r361986926
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-iso9660-image.sh b/nixos/lib/make-iso9660-image.sh
> @@ -117,15 +118,6 @@ xorriso="xorriso
>  
>  $xorriso -output $out/iso/$isoName
>  
> -if test -n "$usbBootable"; then

(I've since tested this both on UEFI, non-UEFI and OSX machines. agreed to do further refactoring in a separate PR)
