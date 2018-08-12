From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild build-vm-with-bootloader fails to build
Date: Sun, 12 Aug 2018 10:36:34 +0000
Message-ID: <44918.c412333828@nixpkgs.nixlore.dev>
In-Reply-To: <44918@nixpkgs.nixlore.dev>
References: <44918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44918#issuecomment-412333828
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `-serial pty` from `QEMU_OPTS` reveals `mknod: /dev/vda2: File exists`

Commenting out the `mknod` succeeds.
