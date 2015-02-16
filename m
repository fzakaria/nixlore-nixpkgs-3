From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update QEMU Nixos Virtual Machine
Date: Mon, 16 Feb 2015 01:33:22 +0000
Message-ID: <5995.c74449288@nixpkgs.nixlore.dev>
In-Reply-To: <5995@nixpkgs.nixlore.dev>
References: <5995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5995#issuecomment-74449288
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused... the (unchanged) comment at the top of qemu-vm.nix says "the root filesystem is a read/writable disk image persistent across VM reboots."

If it's really true that the disk image was already writable, then why do you need to add a step that copies the disk image to $TMPDIR?

(I haven't actually worked with this part of NixOS before; I'm just innocently trying to figure out what's going on :-)
