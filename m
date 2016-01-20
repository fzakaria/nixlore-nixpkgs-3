From: "antonym" <antonym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: make iso network bootable
Date: Wed, 20 Jan 2016 04:36:36 +0000
Message-ID: <2100.c173084719@nixpkgs.nixlore.dev>
In-Reply-To: <2100@nixpkgs.nixlore.dev>
References: <2100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2100#issuecomment-173084719
X-GitHub-Login: antonym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get the ISO booting from memdisk via iPXE, have you all looked into the memdiskfind, phram and mtdblock method to identify where the ISO has been mapped in memory and then mount that once the kernels are loaded?  I've been poking around the internet a bit collecting info about that method [here](https://www.reversengineered.com/2016/01/07/booting-linux-isos-with-memdisk-and-ipxe/).
