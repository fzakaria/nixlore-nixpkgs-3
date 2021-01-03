From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations and rollback to any configuration
Date: Sun, 03 Jan 2021 14:26:07 +0000
Message-ID: <24374.c753625476@nixpkgs.nixlore.dev>
In-Reply-To: <24374@nixpkgs.nixlore.dev>
References: <24374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24374#issuecomment-753625476
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `list-generations` action in #105910 as well which has some additional output like Kernel version and NixOS version compared to the solution by @thanegill.
Many ideas come from the [script that builds the grub-menu](https://github.com/NixOS/nixpkgs/blob/c14f14eeaf919c914e4dec2ce485a5bdc8dd4fec/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh)
