From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-uboot: Init
Date: Thu, 05 Apr 2018 15:36:55 +0000
Message-ID: <38342.c378979034@nixpkgs.nixlore.dev>
In-Reply-To: <38342@nixpkgs.nixlore.dev>
References: <38342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38342#issuecomment-378979034
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved the stuff back into the original `raspberrypi` bootloader. I would like to have `uboot` mounting the `/root` filesystem, to directly load the kernels and prevent copying them to `/boot`. But, I don't know if we could get to this point with `uboot` while still be able to select which kernel/configuration-version to boot.

I'm also still planing to integrate modification of the `config.txt` via the bootloader options.
