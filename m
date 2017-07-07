From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libvirt, KVM USB redirection fails
Date: Fri, 07 Jul 2017 04:52:17 +0000
Message-ID: <27199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27199
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Using USB redirect fails with 'Insufficient permissions'.


### Steps to reproduce
Enable libvirtd and KVM, spin up VM with virt-manager/virsh, try to access USB on spice client.


## Technical details
Nixos 17.09pre110213.01c3847b9c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27199
