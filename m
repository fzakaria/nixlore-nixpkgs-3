From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild build-vm-with-bootloader fails to build
Date: Sun, 02 Sep 2018 17:01:34 +0000
Message-ID: <44918.c417944541@nixpkgs.nixlore.dev>
In-Reply-To: <44918@nixpkgs.nixlore.dev>
References: <44918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44918#issuecomment-417944541
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was only half fixed:
now building the vm works but booting it fails: qemu complains "boot failed: not a bootable disk".
