From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update util-linux to 2.26
Date: Thu, 26 Feb 2015 19:43:20 +0000
Message-ID: <6553.c76253476@nixpkgs.nixlore.dev>
In-Reply-To: <6553@nixpkgs.nixlore.dev>
References: <6553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6553#issuecomment-76253476
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.kernel.org/pub/linux/utils/util-linux/v2.26/v2.26-ReleaseNotes:

> If your use cases depend on sfdisk(8), then it is strongly recommended to be careful and re-test your scripts.

Our nixos/modules/virtualisation/qemu-vm.nix contains a run of `sfdisk`, but it seems a simple command unlikely to get broken.
