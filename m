From: "mfine" <mfine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't Boot LiveCD ISO from USB
Date: Thu, 04 Aug 2016 22:23:23 +0000
Message-ID: <17496.c237701597@nixpkgs.nixlore.dev>
In-Reply-To: <17496@nixpkgs.nixlore.dev>
References: <17496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17496#issuecomment-237701597
X-GitHub-Login: mfine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seem to be device nodes for the hdd:

![img_4822](https://cloud.githubusercontent.com/assets/60851/17420279/b28d3f42-5a56-11e6-8e3b-c1872e3b2e8a.JPG)

The label is 11 character limit - the extra two characters are spaces. I followed the instructions on the wiki to make a bootable USB stick:

> Obtain a USB stick formatted with the VFAT/FAT32 filesystem with enough free disk space to hold the contents of the ISO image.
