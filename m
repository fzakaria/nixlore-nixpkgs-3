From: "hyphon81" <hyphon81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu.conf doesn't point to UEFI
Date: Sat, 22 Jul 2017 15:58:23 +0000
Message-ID: <25209.c317192544@nixpkgs.nixlore.dev>
In-Reply-To: <25209@nixpkgs.nixlore.dev>
References: <25209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25209#issuecomment-317192544
X-GitHub-Login: hyphon81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found it is caused by using chipset Q35.
I'm always using this setting in virt-manager and OpenStack.
(In virt-install, adding option "--machine pc-q35-2.8" or "--machine pc-q35-2.9". The 2.x is QEMU's version)
