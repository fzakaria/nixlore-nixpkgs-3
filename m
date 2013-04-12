From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Plymouth: Work in Progress (not ready to be merged)
Date: Fri, 12 Apr 2013 00:10:39 +0000
Message-ID: <460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plymouth builds successfully (although the expression is hacky). I can run it on my main system: `plymouthd --no-daemon` stays running. I can also run plymouth-set-default-theme and `plymouth --show-splash` which dumps me on to tty1. Nothing else is displayed. I also tested it from a VM (build-vm-with-bootloader) after setting "vga=0x794" in grub2. I get the same results.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/460
base-commit: d71d9542ea791ab34af69861bbf8d44f6f9c368e
