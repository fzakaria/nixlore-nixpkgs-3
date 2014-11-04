From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Live CD on USB stick doesn't work on Mac
Date: Tue, 04 Nov 2014 17:08:19 +0000
Message-ID: <4828.c61676211@nixpkgs.nixlore.dev>
In-Reply-To: <4828@nixpkgs.nixlore.dev>
References: <4828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4828#issuecomment-61676211
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically:

>  For UEFI installations, you should mount the ISO, copy its contents verbatim to your drive

...

> Change the label of the disk partition to the label of the ISO (visible with the blkid command), or

That was just renaming the drive to "NIXOS" in Disk Utility, I think.
