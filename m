From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: make iso network bootable
Date: Wed, 02 Apr 2014 15:17:25 +0000
Message-ID: <2100.c39343055@nixpkgs.nixlore.dev>
In-Reply-To: <2100@nixpkgs.nixlore.dev>
References: <2100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2100#issuecomment-39343055
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, isolinux is one option.
On Apr 2, 2014 4:08 PM, "cillianderoiste" notifications@github.com wrote:

> With syslinux, we should be able to create a hybrid image, which can be
> copied to a usb-stick using dd or burnt to a CD with: isohybrid
> filename.iso
> 
> http://www.syslinux.org/wiki/index.php/Doc/isolinux#HYBRID_CD-ROM.2FHARD_DISK_MODE
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/2100#issuecomment-39334021
> .
