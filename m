From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt: Can't migrate a VM to NixOS
Date: Sun, 26 Nov 2017 22:06:27 +0000
Message-ID: <32086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32086
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a VM running on my Ubuntu 16.04 machine using `libvirt`/`virt-manager`.

I want to use `virt-manager`'s migration feature to move the VM to another host. The other host is a NixOS machine.

If I start the migration, I immediately get `Unable to migrate guest: Cannot check QEMU binary /usr/bin/kvm-spice: No such file or directory`.

Looks like the migrator expects certain programs in certain locations.

I wonder what we can do to make this work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32086
